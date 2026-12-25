package com.mybean;

public class LoginBean {
    private String username;
    private String password;

    public LoginBean(){}

    public void setUsername(String username) {
        this.username = username;
    }
    public void setPassword(String password) {
        this.password = password;
    }

    public String getUsername() {
        return username;
    }
    public String getPassword() {
        return password;
    }

    public boolean check(){
        if(username.equals("zhqr")&&password.equals("123")){
            return true;
        }else{
            return false;
        }
    }
}
