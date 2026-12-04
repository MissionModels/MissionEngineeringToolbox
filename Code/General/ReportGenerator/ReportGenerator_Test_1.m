%%
ClearAll();

%%
outputFilePath = "Example_1.pdf";

%%
r = ReportGenerator();

r.outputFilePath = outputFilePath;

r.GenerateReport();