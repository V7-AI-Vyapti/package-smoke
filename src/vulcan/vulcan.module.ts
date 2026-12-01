import { Module } from '@nestjs/common';
import { DataTabModule } from './data_tab/data-tab.module';
import { FileManagementModule } from './file-management/file-management.module';
import { HealthCheckModule } from './health_check/health-check.module';
import { DataVizModule } from './data_viz/data-viz.module';
@Module({
    imports: [
        HealthCheckModule,
        DataTabModule,
        FileManagementModule,
        DataVizModule,
    ],
})
export class VulcanModule {}
