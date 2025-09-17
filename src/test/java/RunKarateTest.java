import com.intuit.karate.junit5.Karate;

class RunKarateTest {
    @Karate.Test
    Karate testAll() {
        return Karate.run().relativeTo(getClass());
    }
}