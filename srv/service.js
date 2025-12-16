const cds = require('@sap/cds')

module.exports = cds.service.impl(function () {
    const {PoHeader} = this.entities;

    this.before(['CREATE','UPDATE'],PoHeader,async (req) => {
        const {contactEmail,totalAmount,contactPhone,discount,taxAmount} = req.data
        if(contactEmail){
            const email = /^[^@\s]+@[^@\s]+\.[^@\s]+$/
            if(!email.test(contactEmail)){
                req.error('Invalid email. Example: name@example.com');
            }
        }
        if(totalAmount<0){
            req.error('Total Amount Cannot be less than 0');
        }
        if(!/^[0-9]+$/.test(contactPhone)){
            req.error('Phone Number should only contain Numbers');
        }
        if(discount<0 || discount>100){
            req.error('Discounts should range in between 0-100');
        }
        const validation = totalAmount * 0.18
        if(taxAmount>validation||taxAmount<validation){
            req.error('Tax Amount Should not exceed or below 18%');
        }
    });
    
})

// switch (true) {
//             case totalAmount>=10000 || totalAmount<25000:
//                 console.log('You are eligible for 5% discount')
//                 break;
//             case totalAmount>=25000 || totalAmount<50000:
//                 console.log('You are eligible for 15% discount')
//                 break;
//             case totalAmount>=50000:
//                 console.log('You are eligible for 20% discount')
//                 break;
//             default:
//                 console.log('You are eligible for 5% discount')
//             }
