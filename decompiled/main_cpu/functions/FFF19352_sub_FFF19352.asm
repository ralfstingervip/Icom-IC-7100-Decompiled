; ============================================================================
; Function: sub_FFF19352
; Address:  0xFFF19352 - 0xFFF1938A (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF19195 (sub_FFF190F0) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF03CE4 (sub_FFF03CE4) [Code_Near_Call]
;   -> 0xFFF1932F (sub_FFF1932F) [Code_Near_Call]
;   -> 0xFFF19305 (sub_FFF19305) [Code_Near_Call]
;   -> 0xFFF192AF (sub_FFF192AF) [Code_Near_Call]
;   -> 0xFFF1AB13 (sub_FFF1AB13) [Code_Near_Call]
; ============================================================================

sub_FFF19352:
  ; XREF IN: 0xFFF19195(Code_Near_Call)
  FFF19352  6E67              pushm   r6-r7
  FFF19354  EF16              mov.l   r1, r6
  FFF19356  058EA9FE          bsr.a   sub_FFF03CE4  ; XREF OUT: 0xFFF03CE4:sub_FFF03CE4
  FFF1935A  39D5FF            bsr.w   sub_FFF1932F  ; XREF OUT: 0xFFF1932F:sub_FFF1932F
  FFF1935D  EF17              mov.l   r1, r7
  FFF1935F  39A6FF            bsr.w   sub_FFF19305  ; XREF OUT: 0xFFF19305:sub_FFF19305
  FFF19362  5B61              movu.b  r6, r1
  FFF19364  394BFF            bsr.w   sub_FFF192AF  ; XREF OUT: 0xFFF192AF:sub_FFF192AF
  FFF19367  6615              mov.l   #1, r5
  FFF19369  7EA5              push.l  r5
  FFF1936B  6605              mov.l   #0, r5
  FFF1936D  7EA5              push.l  r5
  FFF1936F  FB32262D0000      mov.l   #byte_2D26, r3  ; XREF OUT: 0x00002D26:byte_2D26
  FFF19375  FB22222D0000      mov.l   #byte_2D22, r2  ; XREF OUT: 0x00002D22:byte_2D22
  FFF1937B  6624              mov.l   #2, r4
  FFF1937D  EF71              mov.l   r7, r1
  FFF1937F  05941700          bsr.a   sub_FFF1AB13  ; XREF OUT: 0xFFF1AB13:sub_FFF1AB13
  FFF19383  6280              add     #8, sp
  FFF19385  5B11              movu.b  r1, r1
  FFF19387  3F6702            rtsd    #8, r6-r7
