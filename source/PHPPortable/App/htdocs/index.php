<?php
header("Access-Control-Allow-Origin: *");
if (isset($_GET["p"]) && $_GET["p"] == "null") {
    // header("Access-Control-Allow-Origin: null");
} else if (isset($_GET["p"]) && $_GET["p"] == "80") {
    // header("Access-Control-Allow-Origin: http://localhost");
} else if (isset($_GET["p"])) {
    // header("Access-Control-Allow-Origin: http://localhost:".$_GET["p"]);
} else {
    // header("Access-Control-Allow-Origin: http://localhost:".$_SERVER["SERVER_PORT"]);
}

if (isset($_GET["get-version"]) && $_GET["get-version"] == "true") {
    echo phpversion();
    exit();
}

$arr = array(
	"lightsalmon",
	"salmon",
	"darksalmon",
	"lightcoral",
	"indianred",
	"crimson",
	"firebrick",
	"red",
	"darkred",
	"coral",
	"tomato",
	"orangered",
	"gold",
	"orange",
	"darkorange",
	"lightyellow",
	"lemonchiffon",
	"lightgoldenrodyellow",
	"papayawhip",
	"moccasin",
	"peachpuff",
	"palegoldenrod",
	"khaki",
	"darkkhaki",
	"yellow",
	"lawngreen",
	"chartreuse",
	"limegreen",
	"lime",
	"forestgreen",
	"green",
	"darkgreen",
	"greenyellow",
	"yellowgreen",
	"springgreen",
	"mediumspringgreen",
	"lightgreen",
	"palegreen",
	"darkseagreen",
	"mediumseagreen",
	"seagreen",
	"olive",
	"darkolivegreen",
	"olivedrab",
	"lightcyan",
	"cyan",
	"aqua",
	"aquamarine",
	"mediumaquamarine",
	"paleturquoise",
	"turquoise",
	"mediumturquoise",
	"darkturquoise",
	"lightseagreen",
	"cadetblue",
	"darkcyan",
	"teal",
	"powderblue",
	"lightblue",
	"lightskyblue",
	"skyblue",
	"deepskyblue",
	"lightsteelblue",
	"dodgerblue",
	"cornflowerblue",
	"steelblue",
	"royalblue",
	"blue",
	"mediumblue",
	"darkblue",
	"navy",
	"midnightblue",
	"mediumslateblue",
	"slateblue",
	"darkslateblue",
	"lavender",
	"thistle",
	"plum",
	"violet",
	"orchid",
	"fuchsia",
	"magenta",
	"mediumorchid",
	"mediumpurple",
	"blueviolet",
	"darkviolet",
	"darkorchid",
	"darkmagenta",
	"purple",
	"indigo",
	"pink",
	"lightpink",
	"hotpink",
	"deeppink",
	"palevioletred",
	"mediumvioletred",
	"cornsilk",
	"blanchedalmond",
	"bisque",
	"navajowhite",
	"wheat",
	"burlywood",
	"tan",
	"rosybrown",
	"sandybrown",
	"goldenrod",
	"peru",
	"chocolate",
	"saddlebrown",
	"sienna",
	"brown",
	"maroon",
);
$r1 = rand(0, count($arr)-1);
$r2 = rand(0, count($arr)-1);
$r3 = rand(0, count($arr)-1);
?>

<style>
#current-page,
#default-port {
    font-family: arial;
    font-size: 12px;
    text-align: center;
}

#folder-list {
    margin: auto;
}

#folder-list td {
    padding-right: 10px;
    border: none;
}

#folder-list img {
    vertical-align: middle;
    margin-right: 3px;
    float: none;
}

#dashboard {
    margin: auto;
}

#folder-list a,
#dashboard td,
#dashboard th {
    font-size: 12px;
    font-family: arial;
    text-decoration: none;
    color: black;
}

#folder-list a:hover {
    color: blue;
}

.spacer {
    height: 50px;
}

a.on {
    width: 15px;
    height: 15px;
    border-radius: 15px;
    top: -2px;
    left: -1px;
    position: relative;
    background-color: green;
    content: '';
    display: inline-block;
    visibility: visible;
    border: 2px solid white;
}

a.on:hover {
    border: 2px solid lightgreen;
}

a.off {
    width: 15px;
    height: 15px;
    border-radius: 15px;
    top: -2px;
    left: -1px;
    position: relative;
    background-color: red;
    content: '';
    display: inline-block;
    visibility: visible;
    border: 2px solid white;
}
</style>

<div class="spacer"></div>

<table id="dashboard">
    <tr>
        <th>current page</th>
        <td>:&nbsp;</td>
        <td id="current-page">PHP <?php echo phpversion()?></td>
    </tr>
    <tr>
        <th>default port 80</th>
        <td>:&nbsp;</td>
        <td><a id="default-port"></a></td>
    </tr>
    <tr>
        <th><form style="margin:0" method="post"><button id="refresh">refresh</button></form></th>
        <td>:&nbsp;</td>
        <td style="border:1px solid black; padding: 3px">
			<span style='display:inline-block;width:25px;background:<?php echo $arr[$r1] ?>'>&nbsp;</span>
			<span style='display:inline-block;width:25px;background:<?php echo $arr[$r2] ?>'>&nbsp;</span>
			<span style='display:inline-block;width:25px;background:<?php echo $arr[$r3] ?>'>&nbsp;</span>
		</td>
    </tr>
</table>


<div class="spacer"></div>

<table id="dashboard">
    <thead>
        <tr>
            <th></th><th>&nbsp;32 bit&nbsp;</th><th>&nbsp;64 bit&nbsp;</th>
            <th style="width:3em"></th>
            <th></th><th>&nbsp;32 bit&nbsp;</th><th>&nbsp;64 bit&nbsp;</th>
            <th style="width:3em"></th>
            <th></th><th>&nbsp;32 bit&nbsp;</th><th>&nbsp;64 bit&nbsp;</th>
            <th style="width:3em"></th>
            <th></th><th>&nbsp;32 bit&nbsp;</th><th>&nbsp;64 bit&nbsp;</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td>PHP 5.2</td><th><a class="php5232 off"></a></th><th><a class="php5264 off"></a></th>
            <td></td>
            <td>PHP 7.0</td><th><a class="php7032 off"></a></th><th><a class="php7064 off"></a></th>
            <td></td>
            <td>PHP 8.0</td><th><a class="php8032 off"></a></th><th><a class="php8064 off"></a></th>
            <td></td>
            <td>PHP 9.0</td><th><a class="php9032 off"></a></th><th><a class="php9064 off"></a></th>
        </tr>
        <tr>
            <td>PHP 5.3</td><th><a class="php5332 off"></a></th><th><a class="php5364 off"></a></th>
            <td></td>
            <td>PHP 7.1</td><th><a class="php7132 off"></a></th><th><a class="php7164 off"></a></th>
            <td></td>
            <td>PHP 8.1</td><th><a class="php8132 off"></a></th><th><a class="php8164 off"></a></th>
            <td></td>
            <td>PHP 9.1</td><th><a class="php9132 off"></a></th><th><a class="php9164 off"></a></th>
        </tr>
        <tr>
            <td>PHP 5.4</td><th><a class="php5432 off"></a></th><th><a class="php5464 off"></a></th>
            <td></td>
            <td>PHP 7.2</td><th><a class="php7232 off"></a></th><th><a class="php7264 off"></a></th>
            <td></td>
            <td>PHP 8.2</td><th><a class="php8232 off"></a></th><th><a class="php8264 off"></a></th>
            <td></td>
            <td>PHP 9.2</td><th><a class="php9232 off"></a></th><th><a class="php9264 off"></a></th>
        </tr>
        <tr>
            <td>PHP 5.5</td><th><a class="php5532 off"></a></th><th><a class="php5564 off"></a></th>
            <td></td>
            <td>PHP 7.3</td><th><a class="php7332 off"></a></th><th><a class="php7364 off"></a></th>
            <td></td>
            <td>PHP 8.3</td><th><a class="php8332 off"></a></th><th><a class="php8364 off"></a></th>
            <td></td>
            <td>PHP 9.3</td><th><a class="php9332 off"></a></th><th><a class="php9364 off"></a></th>
        </tr>
        <tr>
            <td>PHP 5.6</td><th><a class="php5632 off"></a></th><th><a class="php5664 off"></a></th>
            <td></td>
            <td>PHP 7.4</td><th><a class="php7432 off"></a></th><th><a class="php7464 off"></a></th>
            <td></td>
            <td>PHP 8.4</td><th><a class="php8432 off"></a></th><th><a class="php8464 off"></a></th>
        </tr>
        <tr>
            <td></td><th></th><th></th>
            <td></td>
            <td></td><th></th><th></th>
            <td></td>
            <td>PHP 8.5</td><th><a class="php8532 off"></a></th><th><a class="php8564 off"></a></th>
            <td></td>
            <td></td><th></th><th></th>
        </tr>
        <tr>
            <td></td><th></th><th></th>
            <td></td>
            <td></td><th></th><th></th>
            <td></td>
            <td>PHP 8.6</td><th><a class="php8632 off"></a></th><th><a class="php8664 off"></a></th>
            <td></td>
            <td></td><th></th><th></th>
        </tr>
        <tr>
            <td></td><th></th><th></th>
            <td></td>
            <td></td><th></th><th></th>
            <td></td>
            <td>PHP 8.7</td><th><a class="php8732 off"></a></th><th><a class="php8764 off"></a></th>
            <td></td>
            <td></td><th></th><th></th>
        </tr>
        <tr>
            <td></td><th></th><th></th>
            <td></td>
            <td></td><th></th><th></th>
            <td></td>
            <td>PHP 8.8</td><th><a class="php8832 off"></a></th><th><a class="php8864 off"></a></th>
            <td></td>
            <td></td><th></th><th></th>
        </tr>
        <tr>
        </tr>
    </tbody>
</table>

<div class="spacer"></div>

<div id="folder-list-container">
<?php
$contents = scandir('.');

foreach ($contents as $item) {
    if ($item == '.' or $item == '..') continue;
    if (is_dir($item)) {
        $dirs[$item] = $item;
    } elseif (is_file($item) and preg_match('/(html*|php)$/', $item)) {
        $files[$item] = $item;
    }
}

$links = array(
    // 'TEXT' => 'RELATIVE_PATH',
);

natcasesort($dirs);
natcasesort($files);
natcasesort($links);

$dirCount = count($dirs);
$fileCount = count($files);
$linkCount = count($links);

$totalContents = $dirCount + $fileCount + $linkCount;
$totalColumn = 5;
$totalRow = ceil($totalContents / $totalColumn);

for ($i = 0; $i < $totalRow; $i++) {
    $rows[$i] = '';
}

$i = 0;
foreach ($dirs as $key => $dir) {
    $rows[$i++ % $totalRow] .= '<td><a href="'.$dir.'"><img src="folder.png"/>'.preg_replace('/^_/', '_ ', $dir).'</a></td>';
}

foreach ($files as $key => $file) {
    $rows[$i++ % $totalRow] .= '<td><a href="'.$file.'"><img src="file.png"/>'.$file.'</a></td>';
}

foreach ($links as $key => $link) {
    $rows[$i++ % $totalRow] .= '<td><a href="'.$link.'"><img src="link.png"/>'.$key.'</a></td>';
}

// NOTE: implode is removed in php8.0
$rowsStr = "";
foreach($rows as $row) {
    if ($rowsStr) {
        $rowsStr .= '</tr><tr>' . $row;
    } else {
        $rowsStr .= $row;
    }
}

echo '<table id="folder-list"><tr>' . $rowsStr . '</tr></table>';

?>
</div>

<div class="spacer"></div>

<script>
document.addEventListener("DOMContentLoaded", () => {
    const protocol = window.location.protocol;

    const requestDefault = new XMLHttpRequest();
    requestDefault.onreadystatechange = responseDefault;
    if (protocol == "file:") {
        requestDefault.open('GET', "http://localhost/?p=null&get-version=true", true);
    } else {
        requestDefault.open('GET', "http://localhost/?p=<?php echo $_SERVER['SERVER_PORT'] ?>&get-version=true", true);
    }
    requestDefault.send();

    function responseDefault() {
        if (requestDefault.readyState !== XMLHttpRequest.DONE || requestDefault.status !== 200) return;

        const elm = document.querySelector("#default-port");
        const cl = elm.classList;
        elm.innerHTML = "PHP " + requestDefault.response;
        elm.setAttribute("href", `http://localhost`);
        elm.setAttribute("title", `goto port http://localhost`);
    }


    [
        "52", "53", "54", "55", "56",
        "70", "71", "72", "73", "74",
        "80", "81", "82", "83", "84", "85", "86", "87", "88",
        "90", "91", "92", "93",
    ]
    .forEach(ver => {
        const request32 = new XMLHttpRequest();
        const request64 = new XMLHttpRequest();

        const url = `http://localhost:${ver}32`;
        request32.onreadystatechange = response32;
        if (protocol == "file:") {
            request32.open('GET', url + "/?p=null&get-version=true", true);
            document.querySelector("#current-page").innerHTML = 'from "file:///"';
            document.querySelector("#folder-list-container").innerHTML = "";
        } else {
            request32.open('GET', url + "/?p=<?php echo $_SERVER['SERVER_PORT'] ?>&get-version=true", true);
        }
        request32.send();

        if (Number(ver) >= 70) {
            const url = `http://localhost:${ver}64`;
            request64.onreadystatechange = response64;
            if (protocol == "file:") {
                request64.open('GET', url + "/?p=null&get-version=true", true);
                document.querySelector("#current-page").innerHTML = 'from "file:///"';
                document.querySelector("#folder-list-container").innerHTML = "";
            } else {
                request64.open('GET', url + "/?p=<?php echo $_SERVER['SERVER_PORT'] ?>&get-version=true", true);
            }
            request64.send();
        }

        function response32() {
            if (request32.readyState !== XMLHttpRequest.DONE || request32.status !== 200) return;

            const elm = document.querySelector(`.php${ver}32`);
            const cl = elm.classList;
            elm.setAttribute("href", `http://localhost:${ver}32`);
            elm.setAttribute("title", `goto port ${ver}32`);
            cl.remove("off");
            cl.add("on");
        }

        function response64() {
            if (request64.readyState !== XMLHttpRequest.DONE || request64.status !== 200) return;

            const elm = document.querySelector(`.php${ver}64`);
            const cl = elm.classList;
            elm.setAttribute("href", `http://localhost:${ver}64`);
            elm.setAttribute("title", `goto port ${ver}64`);
            cl.remove("off");
            cl.add("on");
        }
    });
});

</script>
