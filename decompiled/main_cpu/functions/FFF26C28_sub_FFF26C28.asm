; ============================================================================
; Function: sub_FFF26C28
; Address:  0xFFF26C28 - 0xFFF26C59 (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26C81 (sub_FFF26C7D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; ============================================================================

sub_FFF26C28:
  ; XREF IN: 0xFFF26C81(Code_Near_Call)
  FFF26C28  6040              sub     #4, sp
  FFF26C2A  EC15              mov.l   [r1], r5
  FFF26C2C  5851              movu.b  [r5], r1
  FFF26C2E  059B3DFF          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF26C32  C301              mov.b   r1, 4+var_4[sp]
  FFF26C34  FB12B8B20000      mov.l   #byte_B2B8, r1  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF26C3A  66A3              mov.l   #0Ah, r3
  FFF26C3C  754220            mov.l   #20h, r2 ; ' '
  FFF26C3F  7F88              sstr.b
  FFF26C41  6040              sub     #4, sp
  FFF26C43  F8090601          mov.w   #106h, 8+var_8[sp]
  FFF26C47  FB22B8B20000      mov.l   #byte_B2B8, r2  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF26C4D  710104            add     #8+var_4, sp, r1
  FFF26C50  6624              mov.l   #2, r4
  FFF26C52  6613              mov.l   #1, r3
  FFF26C54  392AE4            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF26C57  6702              rtsd    #2
