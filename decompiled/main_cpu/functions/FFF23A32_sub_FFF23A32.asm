; ============================================================================
; Function: sub_FFF23A32
; Address:  0xFFF23A32 - 0xFFF23A85 (size=83 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF370FC (sub_FFF370FC) [Code_Near_Call]
;   -> 0xFFF1D881 (sub_FFF1D881) [Code_Near_Call]
;   -> 0xFFF3747D (sub_FFF3747D) [Code_Near_Call]
;   -> 0xFFF374C2 (sub_FFF374C2) [Code_Near_Call]
;   -> 0xFFF37518 (sub_FFF37518) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23A32:
  ; XREF IN: 0xFFF7FA2C(Data_Offset)
  FFF23A32  6E68              pushm   r6-r8
  FFF23A34  FB82FBAA0000      mov.l   #byte_AAFB, r8  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF23A3A  5881              movu.b  [r8], r1
  FFF23A3C  05C03601          bsr.a   sub_FFF370FC  ; XREF OUT: 0xFFF370FC:sub_FFF370FC
  FFF23A40  6101              cmp     #0, r1
  FFF23A42  18                bne.s   loc_FFF23A4A  ; XREF OUT: 0xFFF23A4A:loc_FFF23A4A
  FFF23A43  393E9E            bsr.w   sub_FFF1D881  ; XREF OUT: 0xFFF1D881:sub_FFF1D881
  FFF23A46  6607              mov.l   #0, r7
  FFF23A48  2E38              bra.b   loc_FFF23A80  ; XREF OUT: 0xFFF23A80:loc_FFF23A80
loc_FFF23A4A:
  ; XREF IN: 0xFFF23A42(Code_Near_Jump)
  FFF23A4A  5881              movu.b  [r8], r1
  FFF23A4C  05313A01          bsr.a   sub_FFF3747D  ; XREF OUT: 0xFFF3747D:sub_FFF3747D
  FFF23A50  EF16              mov.l   r1, r6
  FFF23A52  5881              movu.b  [r8], r1
  FFF23A54  056E3A01          bsr.a   sub_FFF374C2  ; XREF OUT: 0xFFF374C2:sub_FFF374C2
  FFF23A58  EF17              mov.l   r1, r7
  FFF23A5A  5881              movu.b  [r8], r1
  FFF23A5C  05BC3A01          bsr.a   sub_FFF37518  ; XREF OUT: 0xFFF37518:sub_FFF37518
  FFF23A60  EF14              mov.l   r1, r4
  FFF23A62  FB12853AF2FF      mov.l   #sub_FFF23A85, r1  ; XREF OUT: 0xFFF23A85:sub_FFF23A85
  FFF23A68  6106              cmp     #0, r6
  FFF23A6A  16                beq.s   loc_FFF23A70  ; XREF OUT: 0xFFF23A70:loc_FFF23A70
  FFF23A6B  6602              mov.l   #0, r2
  FFF23A6D  EF23              mov.l   r2, r3
  FFF23A6F  0E                bra.s   loc_FFF23A75  ; XREF OUT: 0xFFF23A75:loc_FFF23A75
loc_FFF23A70:
  ; XREF IN: 0xFFF23A6A(Code_Near_Jump)
  FFF23A70  754325            mov.l   #25h, r3 ; '%'
  FFF23A73  EF12              mov.l   r1, r2
loc_FFF23A75:
  ; XREF IN: 0xFFF23A6F(Code_Near_Jump)
  FFF23A75  39DBB1            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23A78  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF23A7E  F054              bset    #4, [r5].b
loc_FFF23A80:
  ; XREF IN: 0xFFF23A48(Code_Near_Jump)
  FFF23A80  EF71              mov.l   r7, r1
  FFF23A82  3F6803            rtsd    #0Ch, r6-r8
