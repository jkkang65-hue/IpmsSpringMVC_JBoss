// 함수선언식 (function declaration)
//function getIpGroup(str) {

// 기명 함수표현식 (named function expression)
//var getIpGroup = function getIpGroup(str) {

// 익명 함수표현식 (anonymous function expression)
var getIpGroup = function (str) {
	var result = "";
	var ipGroup = str.split(".");
	
	//console.log("ipGroup.length : " + ipGroup.length);
	
/* 방법 1
	for (var i=0; i<ipGroup.length-1; i++) {
		//console.log("ipGroup[" + i + "] : " + ipGroup[i]);
		result = result.concat(ipGroup[i]);
		result = result.concat(".");
		//console.log("result : " + result);
	}
		
	result = result.concat("0");
*/
	result = result.concat(ipGroup[0], ".", ipGroup[1], ".", ipGroup[2], ".0");

	//console.log("result : " + result);
	
	return result;
//}
};

Date.prototype.format = function(f) {
    if (!this.valueOf()) return " ";
 
    var weekName = ["일요일", "월요일", "화요일", "수요일", "목요일", "금요일", "토요일"];
    var d = this;
     
    return f.replace(/(yyyy|yy|MM|dd|E|hh|mm|ss|a\/p)/gi, function($1) {
        switch ($1) {
            case "yyyy": return d.getFullYear();
            case "yy": return (d.getFullYear() % 1000).zf(2);
            case "MM": return (d.getMonth() + 1).zf(2);
            case "dd": return d.getDate().zf(2);
            case "E": return weekName[d.getDay()];
            case "HH": return d.getHours().zf(2);
            case "hh": return ((h = d.getHours() % 12) ? h : 12).zf(2);
            case "mm": return d.getMinutes().zf(2);
            case "ss": return d.getSeconds().zf(2);
            case "a/p": return d.getHours() < 12 ? "오전" : "오후";
            default: return $1;
        }
    });
};
 
String.prototype.string = function(len){var s = '', i = 0; while (i++ < len) { s += this; } return s;};
String.prototype.zf = function(len){return "0".string(len - this.length) + this;};
Number.prototype.zf = function(len){return this.toString().zf(len);};