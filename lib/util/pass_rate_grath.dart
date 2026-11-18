import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PassRateGrath extends StatelessWidget {
  const PassRateGrath({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: BarChart(

        //customizing chart data   
        BarChartData( 
          maxY: 100,
          //customising chart grid
          gridData: FlGridData(
            show: false
            
          ),

          //customising chart borders
          borderData: FlBorderData(
            border: Border(
              left: BorderSide(
                color: Colors.grey,
                width: 1
              ),
              bottom: BorderSide(
                width: 1,
                color: Colors.grey
              )
            ),
            show: true
          ),
          titlesData: FlTitlesData(
            topTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: false
              ),
            ),

            rightTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: false
              ),
            ),

            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 100
              )
            ),

            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const classLevel = [
                    "Form 1",
                    "Form 2",
                    "Form 3",
                    "Form 4",
                  ];
                  return Text(classLevel[value.toInt()]);
                },
              )
            )
          ),         
          barGroups: [
            classGroups(0, 70),
            classGroups(1, 85),
            classGroups(2, 49),
            classGroups(3, 75)
          ]
        )
      ),
    );
  }
}

BarChartGroupData classGroups(int x, double average){
  return BarChartGroupData(
    x: x,
    barsSpace: 1,
    
    barRods: [
      BarChartRodData(
        color: average >=50? Colors.green: Colors.red,
        toY: average,
        width: 25,
        borderRadius: .circular(0),
      )
    ]
  );
}