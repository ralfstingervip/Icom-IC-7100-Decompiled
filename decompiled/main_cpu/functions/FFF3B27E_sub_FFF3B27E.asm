; ============================================================================
; Function: sub_FFF3B27E
; Address:  0xFFF3B27E - 0xFFF3B2CC (size=78 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF3B3A6 (sub_FFF3B395) [Code_Near_Jump]
;   <- 0xFFF3B3BA (sub_FFF3B3A9) [Code_Near_Jump]
;   <- 0xFFF3B3CE (sub_FFF3B3BD) [Code_Near_Jump]
;   <- 0xFFF3B3E7 (sub_FFF3B3D1) [Code_Near_Jump]
;   <- 0xFFF556EB (sub_FFF556B8) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF54F9A (sub_FFF54F9A) [Code_Near_Call]
;   -> 0xFFF5595C (sub_FFF5595C) [Code_Near_Call]
;   -> 0xFFF55997 (sub_FFF55997) [Code_Near_Call]
;   -> 0xFFF55953 (sub_FFF55953) [Code_Near_Call]
;   -> 0xFFF55BF4 (sub_FFF55BF4) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B27E:
  ; XREF IN: 0xFFF86A48(Data_Offset)
  FFF3B27E  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B284  5845              movu.b  [r4], r5
  FFF3B286  6105              cmp     #0, r5
  FFF3B288  1F                bne.s   loc_FFF3B28F  ; XREF OUT: 0xFFF3B28F:loc_FFF3B28F
  FFF3B289  6601              mov.l   #0, r1
  FFF3B28B  050F9D01          bsr.a   sub_FFF54F9A  ; XREF OUT: 0xFFF54F9A:sub_FFF54F9A
loc_FFF3B28F:
  ; XREF IN: 0xFFF3B288(Code_Near_Jump), 0xFFF3B3A6(Code_Near_Jump), 0xFFF3B3BA(Code_Near_Jump), 0xFFF3B3CE(Code_Near_Jump), 0xFFF3B3E7(Code_Near_Jump), 0xFFF556EB(Code_Near_Call)
  FFF3B28F  6E67              pushm   r6-r7
  FFF3B291  05CBA601          bsr.a   sub_FFF5595C  ; XREF OUT: 0xFFF5595C:sub_FFF5595C
  FFF3B295  EF17              mov.l   r1, r7
  FFF3B297  0500A701          bsr.a   sub_FFF55997  ; XREF OUT: 0xFFF55997:sub_FFF55997
  FFF3B29B  EF16              mov.l   r1, r6
  FFF3B29D  05B6A601          bsr.a   sub_FFF55953  ; XREF OUT: 0xFFF55953:sub_FFF55953
  FFF3B2A1  6111              cmp     #1, r1
  FFF3B2A3  1B                bne.s   loc_FFF3B2A6  ; XREF OUT: 0xFFF3B2A6:loc_FFF3B2A6
  FFF3B2A4  6216              add     #1, r6
loc_FFF3B2A6:
  ; XREF IN: 0xFFF3B2A3(Code_Near_Jump)
  FFF3B2A6  EF71              mov.l   r7, r1
  FFF3B2A8  5B66              movu.b  r6, r6
  FFF3B2AA  054AA901          bsr.a   sub_FFF55BF4  ; XREF OUT: 0xFFF55BF4:sub_FFF55BF4
  FFF3B2AE  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B2B4  6016              sub     #1, r6
  FFF3B2B6  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B2BC  D351              mov.w   r1, [r5]
  FFF3B2BE  D346              mov.w   r6, [r4]
  FFF3B2C0  6611              mov.l   #1, r1
  FFF3B2C2  05EB05FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B2C6  6F67              popm    r6-r7
  FFF3B2C8  041D41FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
