package kr.co.mrbid1.svc.announcement.batch;

public class OpenAPIBaseJobBeanRunner {
    public static void main(String[] args) {
        try {
            OpenAPIBaseJobBean job = new OpenAPIBaseJobBean();
            job.getBidPublicInfoService("20240101");
            System.out.println("Job executed successfully.");
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Job execution failed.");
        }
    }
}
