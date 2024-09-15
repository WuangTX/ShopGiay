package model.bean.client;

public class UserDetail {
    private String firstName;
    private String lastName;
    private String adress;
    private int mobile;
    private String emailAddress;
    private int idUser;

    // Getters và Setters
    public String getFirstName() { 
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public String getAdress() {
        return adress;
    }

    public void setAdress(String adress) {
        this.adress = adress;
    }

    public int getMobile() {
        return mobile;
    }

    public void setMobile(int mobile) {
        this.mobile = mobile;
    }

    public String getEmailAddress() {
        return emailAddress;
    }

    public void setEmailAddress(String emailAddress) {
        this.emailAddress = emailAddress;
    }

    public int getIdUser() {
        return idUser;
    }

    public void setIdUser(int idUser) {
        this.idUser = idUser;
    }

	@Override
	public String toString() {
		return "UserDetail [firstName=" + firstName + ", lastName=" + lastName + ", adress=" + adress + ", mobile="
				+ mobile + ", emailAddress=" + emailAddress + ", idUser=" + idUser + "]";
	}
    
    
}
