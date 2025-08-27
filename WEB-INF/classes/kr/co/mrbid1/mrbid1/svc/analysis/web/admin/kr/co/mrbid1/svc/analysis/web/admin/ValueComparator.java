/*
 * Decompiled with CFR 0.152.
 */
package kr.co.mrbid1.svc.analysis.web.admin;

import java.util.Comparator;
import java.util.HashMap;

class ValueComparator
implements Comparator<String> {
    HashMap<String, Integer> map = new HashMap();

    public ValueComparator(HashMap<String, Integer> map) {
        this.map.putAll(map);
    }

    @Override
    public int compare(String s1, String s2) {
        if (this.map.get(s1) >= this.map.get(s2)) {
            return -1;
        }
        return 1;
    }
}
