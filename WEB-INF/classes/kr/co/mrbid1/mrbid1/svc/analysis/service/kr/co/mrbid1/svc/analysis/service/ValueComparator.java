/*
 * Decompiled with CFR 0.152.
 */
package kr.co.mrbid1.svc.analysis.service;

import java.util.Comparator;
import java.util.HashMap;

class ValueComparator
implements Comparator<String> {
    HashMap<String, Double> map = new HashMap();
    String sortStr = "";

    public ValueComparator(HashMap<String, Double> map, String sortStr) {
        this.map.putAll(map);
        this.sortStr = sortStr;
    }

    @Override
    public int compare(String s1, String s2) {
        if (this.sortStr.equals("desc")) {
            if (this.map.get(s1) >= this.map.get(s2)) {
                return -1;
            }
            return 1;
        }
        if (this.map.get(s1) <= this.map.get(s2)) {
            return -1;
        }
        return 1;
    }
}
