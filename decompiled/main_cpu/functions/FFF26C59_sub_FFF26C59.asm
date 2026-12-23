; ============================================================================
; Function: sub_FFF26C59
; Address:  0xFFF26C59 - 0xFFF26C7D (size=36 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF26BD2 (sub_FFF26BD2) [Code_Near_Call]
;   -> 0xFFF26C04 (sub_FFF26C04) [Code_Near_Jump]
; ============================================================================

sub_FFF26C59:
  ; XREF IN: 0xFFF846A4(Data_Offset)
  FFF26C59  7EA6              push.l  r6
  FFF26C5B  EF16              mov.l   r1, r6
  FFF26C5D  FB12B8B20000      mov.l   #byte_B2B8, r1  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF26C63  66A3              mov.l   #0Ah, r3
  FFF26C65  754220            mov.l   #20h, r2 ; ' '
  FFF26C68  7F88              sstr.b
  FFF26C6A  FB12B8B20000      mov.l   #byte_B2B8, r1  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF26C70  EC65              mov.l   [r6], r5
  FFF26C72  5852              movu.b  [r5], r2
  FFF26C74  395EFF            bsr.w   sub_FFF26BD2  ; XREF OUT: 0xFFF26BD2:sub_FFF26BD2
  FFF26C77  EF61              mov.l   r6, r1
  FFF26C79  7EB6              pop     r6
  FFF26C7B  2E89              bra.b   sub_FFF26C04  ; XREF OUT: 0xFFF26C04:sub_FFF26C04
