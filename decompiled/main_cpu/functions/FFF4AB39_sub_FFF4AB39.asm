; ============================================================================
; Function: sub_FFF4AB39
; Address:  0xFFF4AB39 - 0xFFF4ABD3 (size=154 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF47D82 (sub_FFF47C26) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF48627 (sub_FFF48627) [Code_Near_Call]
;   -> 0xFFF483D9 (sub_FFF483D9) [Code_Near_Call]
;   -> 0xFFF1AF11 (sub_FFF1AF11) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF4AB39:
  ; XREF IN: 0xFFF47D82(Code_Near_Call)
  FFF4AB39  6E6A              pushm   r6-r10
  FFF4AB3B  60C0              sub     #0Ch, sp
  FFF4AB3D  EF29              mov.l   r2, r9
  FFF4AB3F  EF1A              mov.l   r1, r10
  FFF4AB41  EF36              mov.l   r3, r6
  FFF4AB43  F814FF            mov.b   #-1, [r1]
  FFF4AB46  EF21              mov.l   r2, r1
  FFF4AB48  5B32              movu.b  r3, r2
  FFF4AB4A  39DDDA            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF4AB4D  6216              add     #1, r6
  FFF4AB4F  EF18              mov.l   r1, r8
  FFF4AB51  EF91              mov.l   r9, r1
  FFF4AB53  5B62              movu.b  r6, r2
  FFF4AB55  39D2DA            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF4AB58  7558FF            cmp     #-1, r8
  FFF4AB5B  2075              beq.b   loc_FFF4ABD0  ; XREF OUT: 0xFFF4ABD0:loc_FFF4ABD0
  FFF4AB5D  7551FF            cmp     #-1, r1
  FFF4AB60  2070              beq.b   loc_FFF4ABD0  ; XREF OUT: 0xFFF4ABD0:loc_FFF4ABD0
  FFF4AB62  6218              add     #1, r8
  FFF4AB64  5B87              movu.b  r8, r7
  FFF4AB66  4717              cmp     r1, r7
  FFF4AB68  2068              beq.b   loc_FFF4ABD0  ; XREF OUT: 0xFFF4ABD0:loc_FFF4ABD0
  FFF4AB6A  7116FF            add     #-1, r1, r6
  FFF4AB6D  FF0276            sub     r7, r6, r2
  FFF4AB70  FF2897            add     r9, r7, r8
  FFF4AB73  6212              add     #1, r2
  FFF4AB75  EF81              mov.l   r8, r1
  FFF4AB77  6603              mov.l   #0, r3
  FFF4AB79  5B22              movu.b  r2, r2
  FFF4AB7B  395ED8            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF4AB7E  6101              cmp     #0, r1
  FFF4AB80  2150              bne.b   loc_FFF4ABD0  ; XREF OUT: 0xFFF4ABD0:loc_FFF4ABD0
  FFF4AB82  6216              add     #1, r6
  FFF4AB84  5B66              movu.b  r6, r6
  FFF4AB86  4376              sub     r7, r6
  FFF4AB88  6166              cmp     #6, r6
  FFF4AB8A  2146              bne.b   loc_FFF4ABD0  ; XREF OUT: 0xFFF4ABD0:loc_FFF4ABD0
  FFF4AB8C  EF82              mov.l   r8, r2
  FFF4AB8E  EF01              mov.l   sp, r1
  FFF4AB90  6623              mov.l   #2, r3
  FFF4AB92  057F03FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF4AB96  718202            add     #2, r8, r2
  FFF4AB99  710104            add     #0Ch+var_8, sp, r1
  FFF4AB9C  6623              mov.l   #2, r3
  FFF4AB9E  057303FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF4ABA2  718204            add     #4, r8, r2
  FFF4ABA5  710108            add     #0Ch+var_4, sp, r1
  FFF4ABA8  6623              mov.l   #2, r3
  FFF4ABAA  056703FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF4ABAE  5801              movu.b  0Ch+var_C[sp], r1
  FFF4ABB0  6101              cmp     #0, r1
  FFF4ABB2  201E              beq.b   loc_FFF4ABD0  ; XREF OUT: 0xFFF4ABD0:loc_FFF4ABD0
  FFF4ABB4  75511F            cmp     #1Fh, r1
  FFF4ABB7  2A19              bgt.b   loc_FFF4ABD0  ; XREF OUT: 0xFFF4ABD0:loc_FFF4ABD0
  FFF4ABB9  B105              movu.b  0Ch+var_8[sp], r5
  FFF4ABBB  6105              cmp     #0, r5
  FFF4ABBD  2013              beq.b   loc_FFF4ABD0  ; XREF OUT: 0xFFF4ABD0:loc_FFF4ABD0
  FFF4ABBF  61C5              cmp     #0Ch, r5
  FFF4ABC1  2A0F              bgt.b   loc_FFF4ABD0  ; XREF OUT: 0xFFF4ABD0:loc_FFF4ABD0
  FFF4ABC3  B205              movu.b  0Ch+var_4[sp], r5
  FFF4ABC5  755563            cmp     #63h, r5 ; 'c'
  FFF4ABC8  2A08              bgt.b   loc_FFF4ABD0  ; XREF OUT: 0xFFF4ABD0:loc_FFF4ABD0
  FFF4ABCA  05FFFDFC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF4ABCE  C3A1              mov.b   r1, [r10]
loc_FFF4ABD0:
  ; XREF IN: 0xFFF4AB5B(Code_Near_Jump), 0xFFF4AB60(Code_Near_Jump), 0xFFF4AB68(Code_Near_Jump), 0xFFF4AB80(Code_Near_Jump), 0xFFF4AB8A(Code_Near_Jump), 0xFFF4ABB2(Code_Near_Jump), 0xFFF4ABB7(Code_Near_Jump), 0xFFF4ABBD(Code_Near_Jump), ... (+2)
  FFF4ABD0  3F6A08            rtsd    #20h, r6-r10
