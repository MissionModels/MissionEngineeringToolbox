classdef ReportGenerator < handle

    properties

        reportData;
        outputFilePath;

    end

    properties

        report;

    end

    methods

        %%
        function this = ReportGenerator()

        end

        %%
        function GenerateReport(this)

            %%
            this.GenerateReportHeader();
            this.CloseReport();

        end

        %%
        function SaveReport(this)

        end

        %%
        function GenerateReportHeader(this)

            import mlreportgen.report.*;

            r = Report(this.outputFilePath, "pdf");

            title = TitlePage;

            title.Title = "My Airplane";
            title.Author = "Pilot A";
            
            add(r, title);
            add(r, TableOfContents);

            this.report = r;

        end

        %%
        function CloseReport(this)

            r = this.report;

            close(r);

            rptview(r);

        end

    end

end