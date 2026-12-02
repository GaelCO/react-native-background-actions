import type { TurboModule } from 'react-native';
import { TurboModuleRegistry } from 'react-native';
// Deep import on purpose: the `CodegenTypes` namespace export from 'react-native' doesn't exist in 0.76.
import type { EventEmitter, UnsafeObject } from 'react-native/Libraries/Types/CodegenTypes';

export type StoppedEvent = {
    reason: string;
};

export interface Spec extends TurboModule {
    start(options: UnsafeObject): Promise<void>;
    stop(): Promise<void>;
    updateNotification(options: UnsafeObject): Promise<void>;
    readonly onExpiration: EventEmitter<void>;
    readonly onStopped: EventEmitter<StoppedEvent>;
}

export default TurboModuleRegistry.getEnforcing<Spec>('RNBackgroundActions');
