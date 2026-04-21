import java.util.Scanner;

interface Billable {
    double calculateTotal();
}

class UtilityBill implements Billable {

    String customerName;
    String billType;
    int previousReading;
    int currentReading;
    int unitsConsumed;

    double totalAmount;
    double taxAmount;
    double finalTotal;

    UtilityBill(String customerName, String billType, int previousReading, int currentReading) {
        this.customerName = customerName;
        this.billType = billType;
        this.previousReading = previousReading;
        this.currentReading = currentReading;
        this.unitsConsumed = currentReading - previousReading;
    }

    public double calculateTotal() {

        if (billType.equalsIgnoreCase("Electricity")) {

            if (unitsConsumed <= 100) {
                totalAmount = unitsConsumed * 1.0;
            } 
            else if (unitsConsumed <= 300) {
                totalAmount = (100 * 1.0) + ((unitsConsumed - 100) * 2.0);
            } 
            else {
                totalAmount = (100 * 1.0) + (200 * 2.0) + ((unitsConsumed - 300) * 5.0);
            }

        } 
        else if (billType.equalsIgnoreCase("Water")) {

            if (unitsConsumed <= 100) {
                totalAmount = unitsConsumed * 0.5;
            } 
            else if (unitsConsumed <= 300) {
                totalAmount = (100 * 0.5) + ((unitsConsumed - 100) * 1.5);
            } 
            else {
                totalAmount = (100 * 0.5) + (200 * 1.5) + ((unitsConsumed - 300) * 3.0);
            }
        }

        taxAmount = totalAmount * 0.10;
        finalTotal = totalAmount + taxAmount;

        return finalTotal;
    }

    void printReceipt() {
        System.out.println("Bill Type     : " + billType);
        System.out.println("Units Consumed: " + unitsConsumed);
        System.out.println("Bill Amount   : $" + totalAmount);
        System.out.println("Tax Amount    : $" + taxAmount);
        System.out.println("Final Total   : $" + finalTotal);
        System.out.println();
    }
}

public class SmartPay {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        while (true) {

            System.out.print("Enter Customer Name (or type Exit): ");
            String name = sc.nextLine();

            if (name.equalsIgnoreCase("Exit")) {
                System.out.println("Program Closed.");
                break;
            }

            System.out.println("\nEnter Electricity Meter Readings");
            System.out.print("Previous Reading: ");
            int ePrev = sc.nextInt();

            System.out.print("Current Reading : ");
            int eCurr = sc.nextInt();

            System.out.println("\nEnter Water Meter Readings");
            System.out.print("Previous Reading: ");
            int wPrev = sc.nextInt();

            System.out.print("Current Reading : ");
            int wCurr = sc.nextInt();
            sc.nextLine();

            if (ePrev > eCurr || wPrev > wCurr) {
                System.out.println("Error: Previous reading cannot be greater than Current reading.\n");
                continue;
            }

            UtilityBill electricityBill = new UtilityBill(name, "Electricity", ePrev, eCurr);
            UtilityBill waterBill = new UtilityBill(name, "Water", wPrev, wCurr);

            electricityBill.calculateTotal();
            waterBill.calculateTotal();

            System.out.println("\n========= DIGITAL RECEIPT =========");
            System.out.println("Customer Name : " + name);
            System.out.println();

            electricityBill.printReceipt();
            waterBill.printReceipt();

            double grandTotal = electricityBill.finalTotal + waterBill.finalTotal;

            System.out.println("Grand Total   : $" + grandTotal);
            System.out.println("===================================\n");
        }

        sc.close();
    }
}