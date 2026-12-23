; ============================================================================
; Function: sub_FFF48EA2
; Address:  0xFFF48EA2 - 0xFFF48EDC (size=58 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF47FFA (sub_FFF47FE7) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF48BC9 (sub_FFF48BC9) [Code_Near_Call]
;   -> 0xFFF4840B (sub_FFF4840B) [Code_Near_Call]
; ============================================================================

sub_FFF48EA2:
  ; XREF IN: 0xFFF47FFA(Code_Near_Call)
  FFF48EA2  7EA6              push.l  r6
  FFF48EA4  6080              sub     #8, sp
  FFF48EA6  EF13              mov.l   r1, r3
  FFF48EA8  6040              sub     #4, sp
  FFF48EAA  F8042E            mov.b   #2Eh, 0Ch+var_C[sp] ; '.'
  FFF48EAD  710104            add     #0Ch+var_8, sp, r1
  FFF48EB0  6654              mov.l   #5, r4
  FFF48EB2  6662              mov.l   #6, r2
  FFF48EB4  3915FD            bsr.w   sub_FFF48BC9  ; XREF OUT: 0xFFF48BC9:sub_FFF48BC9
  FFF48EB7  6240              add     #4, sp
  FFF48EB9  EF01              mov.l   sp, r1
  FFF48EBB  3950F5            bsr.w   sub_FFF4840B  ; XREF OUT: 0xFFF4840B:sub_FFF4840B
  FFF48EBE  711600            add     #0, r1, r6
  FFF48EC1  2116              bne.b   loc_FFF48ED7  ; XREF OUT: 0xFFF48ED7:loc_FFF48ED7
  FFF48EC3  FB12FC0B0000      mov.l   #byte_BFC, r1  ; XREF OUT: 0x00000BFC:byte_BFC
  FFF48EC9  EF02              mov.l   sp, r2
  FFF48ECB  6663              mov.l   #6, r3
  FFF48ECD  7F8F              smovf
  FFF48ECF  FB42040C0000      mov.l   #byte_C04, r4  ; XREF OUT: 0x00000C04:byte_C04
  FFF48ED5  E004              mov.l   8+var_8[sp], [r4]
loc_FFF48ED7:
  ; XREF IN: 0xFFF48EC1(Code_Near_Jump)
  FFF48ED7  EF61              mov.l   r6, r1
  FFF48ED9  3F6603            rtsd    #0Ch, r6-r6
