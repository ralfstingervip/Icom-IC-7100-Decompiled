; ============================================================================
; Function: sub_FFF4D907
; Address:  0xFFF4D907 - 0xFFF4D9CC (size=197 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CB9A (sub_FFF4CB7D) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF4DA2B (sub_FFF4DA2B) [Code_Near_Call]
;   -> 0xFFF4D9CC (sub_FFF4D9CC) [Code_Near_Call]
;   -> 0xFFF57583 (sub_FFF57583) [Code_Near_Call]
;   -> 0xFFF4D8DB (sub_FFF4D8DB) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF4D8B5 (sub_FFF4D8B5) [Code_Near_Call]
;   -> 0xFFF573DD (sub_FFF573DD) [Code_Near_Call]
;   -> 0xFFF5AE91 (sub_FFF5AE91) [Code_Near_Call]
;   -> 0xFFF5745D (sub_FFF5745D) [Code_Near_Call]
;   -> 0xFFF57443 (sub_FFF57443) [Code_Near_Call]
;   -> 0xFFF4D1E9 (sub_FFF4D1E9) [Code_Near_Call]
;   -> 0xFFF4D28F (sub_FFF4D28F) [Code_Near_Call]
; ============================================================================

sub_FFF4D907:
  ; XREF IN: 0xFFF4CB9A(Code_Near_Call)
  FFF4D907  6E68              pushm   r6-r8
  FFF4D909  6080              sub     #8, sp
  FFF4D90B  5B17              movu.b  r1, r7
  FFF4D90D  5B26              movu.b  r2, r6
  FFF4D90F  051CCF00          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF4D913  6608              mov.l   #0, r8
  FFF4D915  6101              cmp     #0, r1
  FFF4D917  3BB000            bne.w   loc_FFF4D9C7  ; XREF OUT: 0xFFF4D9C7:loc_FFF4D9C7
  FFF4D91A  05EB9A00          bsr.a   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF4D91E  6111              cmp     #1, r1
  FFF4D920  1A                bne.s   loc_FFF4D92A  ; XREF OUT: 0xFFF4D92A:loc_FFF4D92A
  FFF4D921  EF71              mov.l   r7, r1
  FFF4D923  EF62              mov.l   r6, r2
  FFF4D925  390601            bsr.w   sub_FFF4DA2B  ; XREF OUT: 0xFFF4DA2B:sub_FFF4DA2B
  FFF4D928  2E0D              bra.b   loc_FFF4D935  ; XREF OUT: 0xFFF4D935:loc_FFF4D935
loc_FFF4D92A:
  ; XREF IN: 0xFFF4D920(Code_Near_Jump)
  FFF4D92A  6121              cmp     #2, r1
  FFF4D92C  210E              bne.b   loc_FFF4D93A  ; XREF OUT: 0xFFF4D93A:loc_FFF4D93A
  FFF4D92E  EF71              mov.l   r7, r1
  FFF4D930  EF62              mov.l   r6, r2
  FFF4D932  399A00            bsr.w   sub_FFF4D9CC  ; XREF OUT: 0xFFF4D9CC:sub_FFF4D9CC
loc_FFF4D935:
  ; XREF IN: 0xFFF4D928(Code_Near_Jump)
  FFF4D935  EF18              mov.l   r1, r8
  FFF4D937  389000            bra.w   loc_FFF4D9C7  ; XREF OUT: 0xFFF4D9C7:loc_FFF4D9C7
loc_FFF4D93A:
  ; XREF IN: 0xFFF4D92C(Code_Near_Jump)
  FFF4D93A  6131              cmp     #3, r1
  FFF4D93C  2010              beq.b   loc_FFF4D94C  ; XREF OUT: 0xFFF4D94C:loc_FFF4D94C
  FFF4D93E  6141              cmp     #4, r1
  FFF4D940  200C              beq.b   loc_FFF4D94C  ; XREF OUT: 0xFFF4D94C:loc_FFF4D94C
  FFF4D942  6151              cmp     #5, r1
  FFF4D944  2042              beq.b   loc_FFF4D986  ; XREF OUT: 0xFFF4D986:loc_FFF4D986
  FFF4D946  6161              cmp     #6, r1
  FFF4D948  2060              beq.b   loc_FFF4D9A8  ; XREF OUT: 0xFFF4D9A8:loc_FFF4D9A8
  FFF4D94A  2E7D              bra.b   loc_FFF4D9C7  ; XREF OUT: 0xFFF4D9C7:loc_FFF4D9C7
loc_FFF4D94C:
  ; XREF IN: 0xFFF4D93C(Code_Near_Jump), 0xFFF4D940(Code_Near_Jump)
  FFF4D94C  EF01              mov.l   sp, r1
  FFF4D94E  6682              mov.l   #8, r2
  FFF4D950  05339C00          bsr.a   sub_FFF57583  ; XREF OUT: 0xFFF57583:sub_FFF57583
  FFF4D954  5805              movu.b  8+var_8[sp], r5
  FFF4D956  75552F            cmp     #2Fh, r5 ; '/'
  FFF4D959  2113              bne.b   loc_FFF4D96C  ; XREF OUT: 0xFFF4D96C:loc_FFF4D96C
  FFF4D95B  3980FF            bsr.w   sub_FFF4D8DB  ; XREF OUT: 0xFFF4D8DB:sub_FFF4D8DB
  FFF4D95E  EF16              mov.l   r1, r6
  FFF4D960  EF17              mov.l   r1, r7
  FFF4D962  05F1B200          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF4D966  4716              cmp     r1, r6
  FFF4D968  294F              blt.b   loc_FFF4D9B7  ; XREF OUT: 0xFFF4D9B7:loc_FFF4D9B7
  FFF4D96A  2E5D              bra.b   loc_FFF4D9C7  ; XREF OUT: 0xFFF4D9C7:loc_FFF4D9C7
loc_FFF4D96C:
  ; XREF IN: 0xFFF4D959(Code_Near_Jump)
  FFF4D96C  3949FF            bsr.w   sub_FFF4D8B5  ; XREF OUT: 0xFFF4D8B5:sub_FFF4D8B5
  FFF4D96F  EF16              mov.l   r1, r6
  FFF4D971  EF17              mov.l   r1, r7
  FFF4D973  056A9A00          bsr.a   sub_FFF573DD  ; XREF OUT: 0xFFF573DD:sub_FFF573DD
  FFF4D977  6101              cmp     #0, r1
  FFF4D979  FCDB10            sceq.l  r1
  FFF4D97C  0515D500          bsr.a   sub_FFF5AE91  ; XREF OUT: 0xFFF5AE91:sub_FFF5AE91
  FFF4D980  4716              cmp     r1, r6
  FFF4D982  291C              blt.b   loc_FFF4D99E  ; XREF OUT: 0xFFF4D99E:loc_FFF4D99E
  FFF4D984  2E43              bra.b   loc_FFF4D9C7  ; XREF OUT: 0xFFF4D9C7:loc_FFF4D9C7
loc_FFF4D986:
  ; XREF IN: 0xFFF4D944(Code_Near_Jump)
  FFF4D986  392FFF            bsr.w   sub_FFF4D8B5  ; XREF OUT: 0xFFF4D8B5:sub_FFF4D8B5
  FFF4D989  EF16              mov.l   r1, r6
  FFF4D98B  EF17              mov.l   r1, r7
  FFF4D98D  05509A00          bsr.a   sub_FFF573DD  ; XREF OUT: 0xFFF573DD:sub_FFF573DD
  FFF4D991  6101              cmp     #0, r1
  FFF4D993  FCDB10            sceq.l  r1
  FFF4D996  05FBD400          bsr.a   sub_FFF5AE91  ; XREF OUT: 0xFFF5AE91:sub_FFF5AE91
  FFF4D99A  4716              cmp     r1, r6
  FFF4D99C  282B              bge.b   loc_FFF4D9C7  ; XREF OUT: 0xFFF4D9C7:loc_FFF4D9C7
loc_FFF4D99E:
  ; XREF IN: 0xFFF4D982(Code_Near_Jump)
  FFF4D99E  EF71              mov.l   r7, r1
  FFF4D9A0  05BD9A00          bsr.a   sub_FFF5745D  ; XREF OUT: 0xFFF5745D:sub_FFF5745D
  FFF4D9A4  6621              mov.l   #2, r1
  FFF4D9A6  2E19              bra.b   loc_FFF4D9BF  ; XREF OUT: 0xFFF4D9BF:loc_FFF4D9BF
loc_FFF4D9A8:
  ; XREF IN: 0xFFF4D948(Code_Near_Jump)
  FFF4D9A8  3933FF            bsr.w   sub_FFF4D8DB  ; XREF OUT: 0xFFF4D8DB:sub_FFF4D8DB
  FFF4D9AB  EF16              mov.l   r1, r6
  FFF4D9AD  EF17              mov.l   r1, r7
  FFF4D9AF  05A4B200          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF4D9B3  4716              cmp     r1, r6
  FFF4D9B5  2812              bge.b   loc_FFF4D9C7  ; XREF OUT: 0xFFF4D9C7:loc_FFF4D9C7
loc_FFF4D9B7:
  ; XREF IN: 0xFFF4D968(Code_Near_Jump)
  FFF4D9B7  EF71              mov.l   r7, r1
  FFF4D9B9  058A9A00          bsr.a   sub_FFF57443  ; XREF OUT: 0xFFF57443:sub_FFF57443
  FFF4D9BD  6611              mov.l   #1, r1
loc_FFF4D9BF:
  ; XREF IN: 0xFFF4D9A6(Code_Near_Jump)
  FFF4D9BF  392AF8            bsr.w   sub_FFF4D1E9  ; XREF OUT: 0xFFF4D1E9:sub_FFF4D1E9
  FFF4D9C2  39CDF8            bsr.w   sub_FFF4D28F  ; XREF OUT: 0xFFF4D28F:sub_FFF4D28F
  FFF4D9C5  6618              mov.l   #1, r8
loc_FFF4D9C7:
  ; XREF IN: 0xFFF4D917(Code_Near_Jump), 0xFFF4D937(Code_Near_Jump), 0xFFF4D94A(Code_Near_Jump), 0xFFF4D96A(Code_Near_Jump), 0xFFF4D984(Code_Near_Jump), 0xFFF4D99C(Code_Near_Jump), 0xFFF4D9B5(Code_Near_Jump)
  FFF4D9C7  EF81              mov.l   r8, r1
  FFF4D9C9  3F6805            rtsd    #14h, r6-r8
