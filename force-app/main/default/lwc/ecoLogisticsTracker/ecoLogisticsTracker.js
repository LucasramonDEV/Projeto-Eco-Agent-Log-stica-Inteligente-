import { LightningElement, track } from 'lwc';
// Note o final do caminho: ...getTrackingStatusLWC
import getTrackingStatus from '@salesforce/apex/LogisticsAgentService.getTrackingStatusLWC'; 

export default class EcoLogisticsTracker extends LightningElement {
    @track trackingData;

    handleTrack() {
        getTrackingStatus({ trackingNumbers: ['ECO12345'] })
            .then(result => {
                this.trackingData = result[0];
            })
            .catch(error => {
                this.trackingData = 'Erro ao consultar rastreio.';
                console.error(error);
            });
    }
}