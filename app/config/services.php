<?php
use Phalcon\DI\FactoryDefault;
use Phalcon\Mvc\View;
use Phalcon\Crypt;
use Phalcon\Mvc\Dispatcher;
use Phalcon\Mvc\Url as UrlResolver;
use Phalcon\Db\Adapter\Pdo\Mysql as MysqlAdapter;
Use Phalcon\Db\Adapter\Pdo\Oracle as OracleAdapter;
use Phalcon\Mvc\View\Engine\Volt as VoltEngine;
use Phalcon\Mvc\Model\Metadata\Files as MetaDataAdapter;
use Phalcon\Session\Adapter\Files as SessionAdapter;
use Phalcon\Flash\Direct as Flash;
use Phalcon\Logger\Adapter\File as FileLogger;
use Phalcon\Logger\Formatter\Line as FormatterLine;

use Filic\Auth\Auth;
use Filic\Acl\Acl;
use Filic\Mail\Mail;
use Filic\TCPDF\tcpdf;
use Filic\mpdf\mpdf\mpdf;
use Filic\Datatables\datatable;

/**
 * The FactoryDefault Dependency Injector automatically register the right services providing a full stack framework
 */
$di = new FactoryDefault();

/**
 * Register the global configuration as config
 */
$di->set('config', $config);

/**
 * The URL component is used to generate all kind of urls in the application
 */
$di->set('url', function () use ($config) {
    $url = new UrlResolver();
    $url->setBaseUri($config->application->baseUri);
    return $url;
}, true);

/**
 * Setting up the view component
 */
$di->set('view', function () use ($config) {

    $view = new View();

    $view->setViewsDir($config->application->viewsDir);

    $view->registerEngines(array(
        '.volt' => function ($view, $di) use ($config) {

            $volt = new VoltEngine($view, $di);

            $volt->setOptions(array(
                'compiledPath' => $config->application->cacheDir . 'volt/',
                'compiledSeparator' => '_'
            ));
                $compiler = $volt->getCompiler();
                $compiler->addFunction('number_format', function ($resolvedArgs, $exprArgs) use ($compiler) {
                    $firstArgument = $compiler->expression($exprArgs[0]['expr']);
                    return 'number_format('.$firstArgument.", 2, '.', ' ')";
                });

            return $volt;
        }
    ));

    return $view;
}, true);

/**
 * Database connection is created based in the parameters defined in the configuration file
 */
/*$di->set('db', function () use ($config) {
    return new MysqlAdapter(array(
        'host' => $config->databaseMySQL->host,
        'username' => $config->databaseMySQL->username,
        'password' => $config->databaseMySQL->password,
        'dbname' => $config->databaseMySQL->dbname
    ));
});*/


$di->set('dbMysql', function () use ($config) {
    return new MysqlAdapter(array(
        'host' => $config->databaseMySQL->host,
        'username' => $config->databaseMySQL->username,
        'password' => $config->databaseMySQL->password,
        'dbname' => $config->databaseMySQL->dbname,
        'charset' => $config->databaseMySQL->charset

    ));
});


$di->set('dbEkok', function () use ($config) {
    return new OracleAdapter(array(
        'dbname' => $config->databaseEkok->dbname,
        'username' => $config->databaseEkok->username,
        'password' => $config->databaseEkok->password
    ));
});

$di->set('dbSB', function () use ($config) {
    return new OracleAdapter(array(
        'dbname' => $config->databaseSB->dbname,
        'username' => $config->databaseSB->username,
        'password' => $config->databaseSB->password
    ));
});

    /**
 * If the configuration specify the use of metadata adapter use it or use memory otherwise
 */
$di->set('modelsMetadata', function () use ($config) {
    return new MetaDataAdapter(array(
        'metaDataDir' => $config->application->cacheDir . 'metaData/'
    ));
});

/**
 * Start the session the first time some component request the session service
 */
$di->set('session', function () {
    $session = new SessionAdapter();
    $session->start();
    return $session;
});

/**
 * Crypt service
 */
$di->set('crypt', function () use ($config) {
    $crypt = new Crypt();
    $crypt->setKey($config->application->cryptSalt);
    return $crypt;
});

/**
 * Dispatcher use a default namespace
 */
$di->set('dispatcher', function () {
    $eventsManager = new \Phalcon\Events\Manager();
    //Attach a listener
    $eventsManager->attach("dispatch", function ($event, $dispatcher, $exception) {
        //controller or action doesn't exist
        if ($event->getType() == 'beforeException') {
            switch ($exception->getCode()) {
                case \Phalcon\Dispatcher::EXCEPTION_HANDLER_NOT_FOUND:
                case \Phalcon\Dispatcher::EXCEPTION_ACTION_NOT_FOUND:
                    $dispatcher->forward(array(
                        'controller' => 'index',
                        'action' => 'notFound'
                    ));

                    return false;
            }
        }
    });
    $dispatcher = new Dispatcher();
    $dispatcher->setDefaultNamespace('Filic\Controllers');
    $dispatcher->setEventsManager($eventsManager);
    return $dispatcher;
});

/**
 * Loading routes from the routes.php file
 */
$di->set('router', function () {
    return require __DIR__ . '/routes.php';
});

/**
 * Flash service with custom CSS classes
 */
$di->set('flash', function () {
    return new Flash(array(
        'error' => 'alert alert-danger',
        'success' => 'alert alert-success',
        'notice' => 'alert alert-info',
        'warning' => 'alert alert-warning'
    ));
});

/**
 * Custom authentication component
 */
$di->set('auth', function () {
    return new Auth();
});

/**
 * Mail service uses AmazonSES
 */
$di->set('mail', function () {
    return new Mail();
});

/**
 * Access Control List
 */
$di->set('acl', function () {
    return new Acl();
});

/*$di->set('datatable', function () {
    return new DatatableLib();
});*/
/**
 * Logger service
 */
$di->set('logger', function ($filename = null, $format = null) use ($config) {
    $format   = $format ?: $config->get('logger')->format;
    $filename = trim($filename ?: $config->get('logger')->filename, '\\/');
    $path     = rtrim($config->get('logger')->path, '\\/') . DIRECTORY_SEPARATOR;

    $formatter = new FormatterLine($format, $config->get('logger')->date);
    $logger    = new FileLogger($path . $filename);

    $logger->setFormatter($formatter);
    $logger->setLogLevel($config->get('logger')->logLevel);

    return $logger;
});


/**
 * Setup response caching values
 */
$di->set('response', function(){
    $response = new \Phalcon\Http\Response();

    // we want the cache to expire at midnight Phx time every night
    $s = strtotime('midnight +1 day') - time();

    $ExpireDate = new \DateTime();
    $ExpireDate->modify('+' . $s . ' seconds');

    $response->setExpires($ExpireDate);

    $response->setHeader('Pragma', 'cache');
    $response->setHeader('Cache-Control', 'public, max-age=' . $s . ', s-max=' . $s . ', must-revalidate, proxy-revalidate');
    return $response;
});


