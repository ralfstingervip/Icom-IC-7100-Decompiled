; ============================================================================
; Function: sub_FFF53F5F
; Address:  0xFFF53F5F - 0xFFF53FC6 (size=103 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF53712 (sub_FFF53710) [Code_Near_Call]
;   <- 0xFFF5387B (sub_FFF537EE) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF5394C (sub_FFF5394C) [Code_Near_Jump]
; ============================================================================

sub_FFF53F5F:
  ; XREF IN: 0xFFF53712(Code_Near_Call), 0xFFF5387B(Code_Near_Call)
  FFF53F5F  7EA6              push.l  r6
  FFF53F61  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF53F67  FB32ECEB0000      mov.l   #byte_EBEC, r3  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53F6D  4A349305          add     593h[r3], r4
  FFF53F71  5A46AD07          movu.b  7ADh[r4], r6
  FFF53F75  FB12EDEB0000      mov.l   #byte_EBED, r1  ; XREF OUT: 0x0000EBED:byte_EBED
  FFF53F7B  EF65              mov.l   r6, r5
  FFF53F7D  6375              mul     #7, r5
  FFF53F7F  FB22C6F10000      mov.l   #byte_F1C6, r2  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53F85  4B51              add     r5, r1
  FFF53F87  05833B00          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF53F8B  660F              mov.l   #0, r15
  FFF53F8D  FDC364            shll    #3, r6, r4
  FFF53F90  73F50F8801        add     #1880Fh, r15, r5
  FFF53F95  FF2154            add     r5, r4, r1
  FFF53F98  FB22C6F10000      mov.l   #byte_F1C6, r2  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53F9E  43F1              sub     r15, r1
  FFF53FA0  6683              mov.l   #8, r3
  FFF53FA2  05AB35FC          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF53FA6  660F              mov.l   #0, r15
  FFF53FA8  6C46              shll    #4, r6
  FFF53FAA  73F54F8E01        add     #18E4Fh, r15, r5
  FFF53FAF  FF2156            add     r5, r6, r1
  FFF53FB2  FB22CEF10000      mov.l   #byte_F1CE, r2  ; XREF OUT: 0x0000F1CE:byte_F1CE
  FFF53FB8  43F1              sub     r15, r1
  FFF53FBA  754310            mov.l   #10h, r3
  FFF53FBD  059035FC          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF53FC1  7EB6              pop     r6
  FFF53FC3  3889F9            bra.w   sub_FFF5394C  ; XREF OUT: 0xFFF5394C:sub_FFF5394C
