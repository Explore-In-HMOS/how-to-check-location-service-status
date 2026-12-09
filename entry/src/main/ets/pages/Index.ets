import { common } from '@kit.AbilityKit';
import LocationService from '../utils/LocationService';

@Entry
@Component
struct Index {
  @State checking: boolean = true;
  @State serviceEnabled: boolean = false;
  @State permissionGranted: boolean = false;
  @State requestingPermission: boolean = false;

  onPageShow(): void {
    this.refreshStatus();
  }

  private async refreshStatus(): Promise<void> {
    this.checking = true;
    this.serviceEnabled = LocationService.isLocationServiceEnabled();
    if (!this.serviceEnabled) {
      this.checking = false;
      return;
    }
    this.permissionGranted = await LocationService.hasLocationPermission();
    this.checking = false;
  }

  private async onGrantPermission(): Promise<void> {
    if (this.requestingPermission) {
      return;
    }
    this.requestingPermission = true;
    const context = this.getUIContext().getHostContext() as common.UIAbilityContext;
    this.permissionGranted = await LocationService.requestLocationPermission(context);
    this.requestingPermission = false;
  }

  private async onOpenSettings(): Promise<void> {
    const context = this.getUIContext().getHostContext() as common.UIAbilityContext;
    await LocationService.openLocationSettings(context);
  }

  @Builder
  WarningView(title: string, description: string, buttonText: string, action: () => void) {
    Column({ space: 12 }) {
      Text(title)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FF6B00')
        .textAlign(TextAlign.Center)
      Text(description)
        .fontSize(14)
        .fontColor('#666666')
        .textAlign(TextAlign.Center)
      Button(buttonText)
        .fontSize(15)
        .width('80%')
        .height(40)
        .onClick(action)
    }
    .width('100%')
    .padding({ left: 16, right: 16 })
    .alignItems(HorizontalAlign.Center)
  }

  build() {
    Column() {
      if (this.checking) {
        Text('Checking location service...')
          .fontSize(15)
          .fontColor('#666666')
      } else if (!this.serviceEnabled) {
        this.WarningView(
          'Location Service Disabled',
          'Turn on location service in watch settings to continue.',
          'Open Settings',
          () => {
            this.onOpenSettings();
          }
        )
      } else if (!this.permissionGranted) {
        this.WarningView(
          'Location Permission Required',
          'Allow location access to use this feature.',
          this.requestingPermission ? 'Requesting...' : 'Grant Permission',
          () => {
            this.onGrantPermission();
          }
        )
      } else {
        Column({ space: 8 }) {
          Text('Location Service Ready')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor('#00A870')
          Text('Service and permission are both available.')
            .fontSize(14)
            .fontColor('#666666')
            .textAlign(TextAlign.Center)
        }
        .alignItems(HorizontalAlign.Center)
      }
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
