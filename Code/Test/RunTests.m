%%
ClearAll();

%%
[testResults, coverageResults] = runtests("IncludeSubfolders", true, ReportCoverageFor=pwd);

%%
disp(' ');
disp('Test Results:');
disp(' ');
disp(testResults);

disp(' ');
disp('Coverage Results:');
disp(' ');
disp(coverageResults);
disp(' ');
