; ============================================================================
; Function: sub_FFF53C1C
; Address:  0xFFF53C1C - 0xFFF53C7A (size=94 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3886E (sub_FFF3886E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF53C1C:
  ; XREF IN: 0xFFF3886E(Code_Near_Call)
  FFF53C1C  7EA6              push.l  r6
  FFF53C1E  FB627FF10000      mov.l   #byte_F17F, r6  ; XREF OUT: 0x0000F17F:byte_F17F
  FFF53C24  5864              movu.b  [r6], r4
  FFF53C26  FBF244CF0000      mov.l   #byte_CF44, r15  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF53C2C  FEC4F5            movu.b  [r4, r15], r5
  FFF53C2F  FB22EDEB0000      mov.l   #byte_EBED, r2  ; XREF OUT: 0x0000EBED:byte_EBED
  FFF53C35  6375              mul     #7, r5
  FFF53C37  4B52              add     r5, r2
  FFF53C39  FB12C6F10000      mov.l   #byte_F1C6, r1  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53C3F  052E3F00          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF53C43  5865              movu.b  [r6], r5
  FFF53C45  FBF244CF0000      mov.l   #byte_CF44, r15  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF53C4B  FEC5F4            movu.b  [r5, r15], r4
  FFF53C4E  6603              mov.l   #0, r3
  FFF53C50  6C44              shll    #4, r4
  FFF53C52  73354F8E01        add     #18E4Fh, r3, r5
  FFF53C57  FF2154            add     r5, r4, r1
  FFF53C5A  FB22CEF10000      mov.l   #byte_F1CE, r2  ; XREF OUT: 0x0000F1CE:byte_F1CE
  FFF53C60  4331              sub     r3, r1
  FFF53C62  754310            mov.l   #10h, r3
  FFF53C65  054939FC          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF53C69  FB52ECEB0000      mov.l   #byte_EBEC, r5  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53C6F  F25FF305          bclr    #7, 5F3h[r5].b
  FFF53C73  F9645F00          mov.b   #0, 5Fh[r6]
  FFF53C77  3F6601            rtsd    #4, r6-r6
