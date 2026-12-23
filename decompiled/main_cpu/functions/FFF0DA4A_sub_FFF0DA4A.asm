; ============================================================================
; Function: sub_FFF0DA4A
; Address:  0xFFF0DA4A - 0xFFF0DB2F (size=229 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0E275 (sub_FFF0C94B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0D8E7 (sub_FFF0D8E7) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9DC9C: '#Comment='
;   0xFFF9DCA6: '#MapRev='
;   0xFFF9DCAF: '#EtcData='
; ============================================================================

sub_FFF0DA4A:
  ; XREF IN: 0xFFF0E275(Code_Near_Call)
  FFF0DA4A  6E69              pushm   r6-r9
  FFF0DA4C  60C0              sub     #0Ch, sp
  FFF0DA4E  711601            add     #1, r1, r6
  FFF0DA51  754533            mov.l   #33h, r5 ; '3'
  FFF0DA54  F81433            mov.b   #33h, [r1] ; '3'
  FFF0DA57  FD2065            mov.b   r5, [r6+]
  FFF0DA5A  754439            mov.l   #39h, r4 ; '9'
  FFF0DA5D  FD2064            mov.b   r4, [r6+]
  FFF0DA60  FD2065            mov.b   r5, [r6+]
  FFF0DA63  754530            mov.l   #30h, r5 ; '0'
  FFF0DA66  FD2065            mov.b   r5, [r6+]
  FFF0DA69  FD2065            mov.b   r5, [r6+]
  FFF0DA6C  FD2065            mov.b   r5, [r6+]
  FFF0DA6F  754531            mov.l   #31h, r5 ; '1'
  FFF0DA72  FD2065            mov.b   r5, [r6+]
  FFF0DA75  66D9              mov.l   #0Dh, r9
  FFF0DA77  FD2069            mov.b   r9, [r6+]
  FFF0DA7A  66A8              mov.l   #0Ah, r8
  FFF0DA7C  FD2068            mov.b   r8, [r6+]
  FFF0DA7F  EF17              mov.l   r1, r7
  FFF0DA81  FB229CDCF9FF      mov.l   #aComment, r2; "#Comment="  ; XREF OUT: 0xFFF9DC9C:aComment
  FFF0DA87  6693              mov.l   #9, r3
  FFF0DA89  EF61              mov.l   r6, r1
  FFF0DA8B  7F8F              smovf
  FFF0DA8D  6296              add     #9, r6
  FFF0DA8F  FD2069            mov.b   r9, [r6+]
  FFF0DA92  FD2068            mov.b   r8, [r6+]
  FFF0DA95  FB22A6DCF9FF      mov.l   #aMaprev_0, r2; "#MapRev="  ; XREF OUT: 0xFFF9DCA6:aMaprev_0
  FFF0DA9B  6683              mov.l   #8, r3
  FFF0DA9D  EF61              mov.l   r6, r1
  FFF0DA9F  7F8F              smovf
  FFF0DAA1  6625              mov.l   #2, r5
  FFF0DAA3  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0DAA9  42458001          sub     180h[r4], r5
  FFF0DAAD  5B54              movu.b  r5, r4
  FFF0DAAF  6286              add     #8, r6
  FFF0DAB1  EF43              mov.l   r4, r3
  FFF0DAB3  714530            add     #30h, r4, r5 ; '0'
  FFF0DAB6  61A4              cmp     #0Ah, r4
  FFF0DAB8  2937              blt.b   loc_FFF0DAEF  ; XREF OUT: 0xFFF0DAEF:loc_FFF0DAEF
  FFF0DABA  EF35              mov.l   r3, r5
  FFF0DABC  755364            cmp     #64h, r3 ; 'd'
  FFF0DABF  2918              blt.b   loc_FFF0DAD7  ; XREF OUT: 0xFFF0DAD7:loc_FFF0DAD7
  FFF0DAC1  EF34              mov.l   r3, r4
  FFF0DAC3  FD748564          div     #64h, r5 ; 'd'
  FFF0DAC7  FD748464          div     #64h, r4 ; 'd'
  FFF0DACB  715530            add     #30h, r5, r5 ; '0'
  FFF0DACE  751464            mul     #64h, r4 ; 'd'
  FFF0DAD1  FD2065            mov.b   r5, [r6+]
  FFF0DAD4  FF0543            sub     r4, r3, r5
loc_FFF0DAD7:
  ; XREF IN: 0xFFF0DABF(Code_Near_Jump)
  FFF0DAD7  FD74850A          div     #0Ah, r5
  FFF0DADB  715530            add     #30h, r5, r5 ; '0'
  FFF0DADE  C365              mov.b   r5, [r6]
  FFF0DAE0  EF35              mov.l   r3, r5
  FFF0DAE2  FD74850A          div     #0Ah, r5
  FFF0DAE6  63A5              mul     #0Ah, r5
  FFF0DAE8  4353              sub     r5, r3
  FFF0DAEA  713530            add     #30h, r3, r5 ; '0'
  FFF0DAED  6216              add     #1, r6
loc_FFF0DAEF:
  ; XREF IN: 0xFFF0DAB8(Code_Near_Jump)
  FFF0DAEF  C365              mov.b   r5, [r6]
  FFF0DAF1  6216              add     #1, r6
  FFF0DAF3  FD2069            mov.b   r9, [r6+]
  FFF0DAF6  FD2068            mov.b   r8, [r6+]
  FFF0DAF9  FB22AFDCF9FF      mov.l   #aEtcdata_0, r2; "#EtcData="  ; XREF OUT: 0xFFF9DCAF:aEtcdata_0
  FFF0DAFF  6693              mov.l   #9, r3
  FFF0DB01  EF61              mov.l   r6, r1
  FFF0DB03  7F8F              smovf
  FFF0DB05  6296              add     #9, r6
  FFF0DB07  39E0FD            bsr.w   sub_FFF0D8E7  ; XREF OUT: 0xFFF0D8E7:sub_FFF0D8E7
  FFF0DB0A  E301              mov.l   r1, 0Ch+var_C[sp]
  FFF0DB0C  EF02              mov.l   sp, r2
  FFF0DB0E  710104            add     #0Ch+var_8, sp, r1
  FFF0DB11  6643              mov.l   #4, r3
  FFF0DB13  05BFD100          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF0DB17  710204            add     #0Ch+var_8, sp, r2
  FFF0DB1A  6683              mov.l   #8, r3
  FFF0DB1C  EF61              mov.l   r6, r1
  FFF0DB1E  7F8F              smovf
  FFF0DB20  6286              add     #8, r6
  FFF0DB22  FD2069            mov.b   r9, [r6+]
  FFF0DB25  FD2068            mov.b   r8, [r6+]
  FFF0DB28  4376              sub     r7, r6
  FFF0DB2A  5B61              movu.b  r6, r1
  FFF0DB2C  3F6907            rtsd    #1Ch, r6-r9
