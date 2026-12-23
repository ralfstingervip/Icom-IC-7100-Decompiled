; ============================================================================
; Function: sub_FFF53C7A
; Address:  0xFFF53C7A - 0xFFF53CC9 (size=79 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B965 (sub_FFF3B965) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Jump]
; ============================================================================

sub_FFF53C7A:
  ; XREF IN: 0xFFF3B965(Code_Near_Call)
  FFF53C7A  7EA6              push.l  r6
  FFF53C7C  FB627FF10000      mov.l   #byte_F17F, r6  ; XREF OUT: 0x0000F17F:byte_F17F
  FFF53C82  5864              movu.b  [r6], r4
  FFF53C84  FBF244CF0000      mov.l   #byte_CF44, r15  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF53C8A  FEC4F5            movu.b  [r4, r15], r5
  FFF53C8D  FB22EDEB0000      mov.l   #byte_EBED, r2  ; XREF OUT: 0x0000EBED:byte_EBED
  FFF53C93  6375              mul     #7, r5
  FFF53C95  4B52              add     r5, r2
  FFF53C97  FB12C6F10000      mov.l   #byte_F1C6, r1  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53C9D  05D03E00          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF53CA1  5865              movu.b  [r6], r5
  FFF53CA3  FBF244CF0000      mov.l   #byte_CF44, r15  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF53CA9  FEC5F4            movu.b  [r5, r15], r4
  FFF53CAC  6603              mov.l   #0, r3
  FFF53CAE  6C44              shll    #4, r4
  FFF53CB0  73354F8E01        add     #18E4Fh, r3, r5
  FFF53CB5  FF2154            add     r5, r4, r1
  FFF53CB8  FB22CEF10000      mov.l   #byte_F1CE, r2  ; XREF OUT: 0x0000F1CE:byte_F1CE
  FFF53CBE  4331              sub     r3, r1
  FFF53CC0  754310            mov.l   #10h, r3
  FFF53CC3  7EB6              pop     r6
  FFF53CC5  04E938FC          bra.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
