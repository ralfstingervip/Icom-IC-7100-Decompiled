; ============================================================================
; Function: sub_FFF27E22
; Address:  0xFFF27E22 - 0xFFF27E81 (size=95 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9E8D2: 'CSQL Digital Code'
; ============================================================================

sub_FFF27E22:
  ; XREF IN: 0xFFF84878(Data_Offset)
  FFF27E22  6040              sub     #4, sp
  FFF27E24  FB42ADD50000      mov.l   #byte_D5AD, r4  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF27E2A  5844              movu.b  [r4], r4
  FFF27E2C  FB52BFD30000      mov.l   #byte_D3BF, r5  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF27E32  751424            mul     #24h, r4 ; '$'
  FFF27E35  4B45              add     r4, r5
  FFF27E37  B3D1              movu.b  0Eh[r5], r1
  FFF27E39  05902BFF          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF27E3D  C301              mov.b   r1, 4+var_4[sp]
  FFF27E3F  FB12A2B20000      mov.l   #byte_B2A2, r1  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF27E45  754314            mov.l   #14h, r3
  FFF27E48  754220            mov.l   #20h, r2 ; ' '
  FFF27E4B  7F88              sstr.b
  FFF27E4D  FB12B8B20000      mov.l   #byte_B2B8, r1  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF27E53  66A3              mov.l   #0Ah, r3
  FFF27E55  754220            mov.l   #20h, r2 ; ' '
  FFF27E58  7F88              sstr.b
  FFF27E5A  FB22D2E8F9FF      mov.l   #aCsqlDigitalCod, r2; "CSQL Digital Code"  ; XREF OUT: 0xFFF9E8D2:aCsqlDigitalCod
  FFF27E60  FB12A2B20000      mov.l   #byte_B2A2, r1  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF27E66  05A12CFF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF27E6A  6040              sub     #4, sp
  FFF27E6C  F80506            mov.w   #6, 8+var_8[sp]
  FFF27E6F  FB22B8B20000      mov.l   #byte_B2B8, r2  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF27E75  710104            add     #8+var_4, sp, r1
  FFF27E78  6624              mov.l   #2, r4
  FFF27E7A  6613              mov.l   #1, r3
  FFF27E7C  3902D2            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF27E7F  6702              rtsd    #2
