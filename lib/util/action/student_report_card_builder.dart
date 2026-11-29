import 'dart:typed_data';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pdfwidgets;
import 'package:printing/printing.dart';
import 'package:student_manager/util/models/student.dart';


class StudentReportCardBuilder {
  static Future <Uint8List> reportBuilder({
    required Student studentInfo,
    required String term,
    required String headTeachersName,
    String schoolName = "Success Academy",
  }) async{
    final pdfDoc = pdfwidgets.Document();

    pdfDoc.addPage(
      pdfwidgets.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pdfwidgets.EdgeInsets.all(30),
        build: ((context) {
          return pdfwidgets.Column(
            children: [
              pdfwidgets.Text(
                "🎓",
                style: pdfwidgets.TextStyle(
                  fontSize: 30,
                )
                
              ),

              pdfwidgets.SizedBox(
                height: 5
              ),
              

              pdfwidgets.Text(
                schoolName,
                style: pdfwidgets.TextStyle(
                  fontWeight: .bold,
                  fontSize: 20,
                )
              ),

              pdfwidgets.SizedBox(
                height: 5
              ),

              pdfwidgets.Text(
                "Student report card",
                // style: pdfwidgets.TextStyle(
                //   fontSize: 20,
                // )
              ),
              pdfwidgets.SizedBox(
                height: 5
              ),

              pdfwidgets.Divider(
                color: PdfColors.grey,
              ),

              pdfwidgets.SizedBox(
                height: 5
              ),

            pdfwidgets.SizedBox(
              width: double.infinity,
              child: pdfwidgets.Column(
                crossAxisAlignment: .start,
                children: [
                  

                  pdfwidgets.SizedBox(
                    height: 8
                  ),

                  pdfwidgets.Row(
                    mainAxisAlignment: .start,
                    children: [
                      pdfwidgets.SizedBox(
                        width: 300,
                        child: studentDetail(
                          title: "Name",
                          value: "${studentInfo.fName} ${studentInfo.lname}",
                        ),
                      ),

                      studentDetail(
                        title: "Gender",
                        value: studentInfo.gender
                      ),
                      
                    ]
                  ),

                  pdfwidgets.SizedBox(
                    height: 5,
                  ),

                  pdfwidgets.Row(
                    mainAxisAlignment: .start,
                    children: [
                      pdfwidgets.SizedBox(
                        width: 300,
                        child: studentDetail(
                          title: "RegNumber",
                          value: studentInfo.regNo
                        ),
                      ),

                      studentDetail(
                        title: "Class",
                        value: studentInfo.studentClass
                      ),
                    ]
                  ),

                  pdfwidgets.SizedBox(
                    height: 5,
                  ),

                  pdfwidgets.Divider(
                    color: PdfColors.grey,
                  ),
                ]                
              )
            ), 

            pdfwidgets.SizedBox(
              height: 10
            ),

            gradesTable(),

            ]
          );

          
        }
      )
    )
    );
    return pdfDoc.save();
  }

  Future <void> expotReportCard({
    required BuildContext context,
    required Student studentInfo,
    required String term,
    required String headTeachersName, 
  })async {
    final pdfBytes = await reportBuilder(
      studentInfo: studentInfo,
      term: term,
      headTeachersName: headTeachersName
    );

    await Printing.layoutPdf(
      onLayout:(format) => pdfBytes,
      name: "Report for ${studentInfo.regNo}.pdf",
    );
  }
}

pdfwidgets.Widget studentDetail({
  required String title,
  required String value,
}){
  return pdfwidgets.Row(
    children: [
      pdfwidgets.SizedBox(
        width: 80,
        child: pdfwidgets.Text(title,
          style: pdfwidgets.TextStyle(
            color: PdfColors.grey
          )
        ),
      ),

      pdfwidgets.Text(
        value, 
        style: pdfwidgets.TextStyle(
          fontWeight: .bold
        )
      ),
    ]
  );
}

pdfwidgets.Widget gradesTable(){
  return pdfwidgets.Table(
    border: pdfwidgets.TableBorder.all(color: PdfColors.grey300, width: 0.5,),

    columnWidths: {
     0: pdfwidgets.FlexColumnWidth(3),
     1: pdfwidgets.FlexColumnWidth(1.2),
     2: pdfwidgets.FlexColumnWidth(1),
     3: pdfwidgets.FlexColumnWidth(2),
    },

    children: [
      pdfwidgets.TableRow(
        decoration: pdfwidgets.BoxDecoration(
          color: PdfColors.grey,
        ),

        children: [
        tableHeader('Subject'),
        tableHeader('Score(%)'),
        tableHeader('Grade'),
        tableHeader('Remark'),
      ]),

      pdfwidgets.TableRow(children: [
        tableCell("Mathematics" ,pdfwidgets.Alignment.topLeft),
        tableCell("79" ,pdfwidgets.Alignment.topCenter),
        tableCell("B" ,pdfwidgets.Alignment.topCenter),
        tableCell("Average",pdfwidgets.Alignment.topLeft),
      ]),

      pdfwidgets.TableRow(children: [
        tableCell("Biology" ,pdfwidgets.Alignment.topLeft),
        tableCell("93" ,pdfwidgets.Alignment.topCenter),
        tableCell("A" ,pdfwidgets.Alignment.topCenter),
        tableCell("Average",pdfwidgets.Alignment.topLeft),
      ]),

      pdfwidgets.TableRow(children: [
        tableCell("Physics" ,pdfwidgets.Alignment.topLeft),
        tableCell("83" ,pdfwidgets.Alignment.topCenter),
        tableCell("A" ,pdfwidgets.Alignment.topCenter),
        tableCell("Average",pdfwidgets.Alignment.topLeft),
      ]),

      pdfwidgets.TableRow(children: [
        tableCell("Chemistry" ,pdfwidgets.Alignment.topLeft),
        tableCell("75" ,pdfwidgets.Alignment.topCenter),
        tableCell("B" ,pdfwidgets.Alignment.topCenter),
        tableCell("Average",pdfwidgets.Alignment.topLeft),
      ]),

      pdfwidgets.TableRow(children: [
        tableCell("Chichewa" ,pdfwidgets.Alignment.topLeft),
        tableCell("70" ,pdfwidgets.Alignment.topCenter),
        tableCell("B" ,pdfwidgets.Alignment.topCenter),
        tableCell("Average",pdfwidgets.Alignment.topLeft),
      ]),

      pdfwidgets.TableRow(children: [
        tableCell("English" ,pdfwidgets.Alignment.topLeft),
        tableCell("77" ,pdfwidgets.Alignment.topCenter),
        tableCell("B" ,pdfwidgets.Alignment.topCenter),
        tableCell("Average",pdfwidgets.Alignment.topLeft),
      ]),

    ]
  );
}

pdfwidgets.Widget tableHeader(String headerText){
  return pdfwidgets.Padding(
    padding: pdfwidgets.EdgeInsets.all(8),
    child: pdfwidgets.Text(
      headerText,
      style: pdfwidgets.TextStyle(
        fontWeight: .bold,
      )
    ),
  );
}

pdfwidgets.Widget tableCell(String content, pdfwidgets.Alignment textAlignment){
  return pdfwidgets.Container(
    padding: pdfwidgets.EdgeInsets.all(8),
    child: pdfwidgets.Align(
      alignment: textAlignment,
      child: pdfwidgets.Text(content),
    )
  );
}