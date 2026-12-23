; ============================================================================
; Function: sub_FFF53B7C
; Address:  0xFFF53B7C - 0xFFF53BCF (size=83 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3883D (sub_FFF3883B) [Code_Near_Call]
;   <- 0xFFF38856 (sub_FFF38850) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF53F50 (sub_FFF53F50) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
; ============================================================================

sub_FFF53B7C:
  ; XREF IN: 0xFFF3883D(Code_Near_Call), 0xFFF38856(Code_Near_Call)
  FFF53B7C  7EA6              push.l  r6
  FFF53B7E  5B16              movu.b  r1, r6
  FFF53B80  39D003            bsr.w   sub_FFF53F50  ; XREF OUT: 0xFFF53F50:sub_FFF53F50
  FFF53B83  6101              cmp     #0, r1
  FFF53B85  2112              bne.b   loc_FFF53B97  ; XREF OUT: 0xFFF53B97:loc_FFF53B97
  FFF53B87  6106              cmp     #0, r6
  FFF53B89  2041              beq.b   loc_FFF53BCA  ; XREF OUT: 0xFFF53BCA:loc_FFF53BCA
  FFF53B8B  6603              mov.l   #0, r3
  FFF53B8D  6612              mov.l   #1, r2
  FFF53B8F  6631              mov.l   #3, r1
  FFF53B91  051DD4FB          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF53B95  2E35              bra.b   loc_FFF53BCA  ; XREF OUT: 0xFFF53BCA:loc_FFF53BCA
loc_FFF53B97:
  ; XREF IN: 0xFFF53B85(Code_Near_Jump)
  FFF53B97  6106              cmp     #0, r6
  FFF53B99  202C              beq.b   loc_FFF53BC5  ; XREF OUT: 0xFFF53BC5:loc_FFF53BC5
  FFF53B9B  FB12C6F10000      mov.l   #byte_F1C6, r1  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53BA1  6683              mov.l   #8, r3
  FFF53BA3  754220            mov.l   #20h, r2 ; ' '
  FFF53BA6  7F88              sstr.b
  FFF53BA8  FB12CEF10000      mov.l   #byte_F1CE, r1  ; XREF OUT: 0x0000F1CE:byte_F1CE
  FFF53BAE  754310            mov.l   #10h, r3
  FFF53BB1  754220            mov.l   #20h, r2 ; ' '
  FFF53BB4  7F88              sstr.b
  FFF53BB6  FB52ECEB0000      mov.l   #byte_EBEC, r5  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53BBC  F257F305          bset    #7, 5F3h[r5].b
  FFF53BC0  FA54F20500        mov.b   #0, 5F2h[r5]
loc_FFF53BC5:
  ; XREF IN: 0xFFF53B99(Code_Near_Jump)
  FFF53BC5  6601              mov.l   #0, r1
  FFF53BC7  3F6601            rtsd    #4, r6-r6
loc_FFF53BCA:
  ; XREF IN: 0xFFF53B89(Code_Near_Jump), 0xFFF53B95(Code_Near_Jump)
  FFF53BCA  6611              mov.l   #1, r1
  FFF53BCC  3F6601            rtsd    #4, r6-r6
