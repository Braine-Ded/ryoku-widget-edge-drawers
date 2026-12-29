import QtQuick
Item { property string title; property list<string> nameFilters; property url selectedFile; property int opened; signal accepted(); function open() { opened++; } }
