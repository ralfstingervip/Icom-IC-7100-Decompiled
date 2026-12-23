; ============================================================================
; Function: sub_FFF4C0BF
; Address:  0xFFF4C0BF - 0xFFF4C15B (size=156 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF384E8 (sub_FFF384E4) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF4EECD (sub_FFF4EECD) [Code_Near_Call]
;   -> 0xFFF4E555 (sub_FFF4E555) [Code_Near_Call]
;   -> 0xFFF4BD5A (sub_FFF4BD5A) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Call]
; ============================================================================

sub_FFF4C0BF:
  ; XREF IN: 0xFFF384E8(Code_Near_Call)
  FFF4C0BF  7100EC            add     #-14h, sp, sp
  FFF4C0C2  EF01              mov.l   sp, r1
  FFF4C0C4  6683              mov.l   #8, r3
  FFF4C0C6  754220            mov.l   #20h, r2 ; ' '
  FFF4C0C9  7F88              sstr.b
  FFF4C0CB  056928FF          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF4C0CF  054329FF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF4C0D3  FB42FA390000      mov.l   #byte_39FA, r4  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C0D9  594597            movu.b  97h[r4], r5
  FFF4C0DC  6105              cmp     #0, r5
  FFF4C0DE  2010              beq.b   loc_FFF4C0EE  ; XREF OUT: 0xFFF4C0EE:loc_FFF4C0EE
  FFF4C0E0  6115              cmp     #1, r5
  FFF4C0E2  2016              beq.b   loc_FFF4C0F8  ; XREF OUT: 0xFFF4C0F8:loc_FFF4C0F8
  FFF4C0E4  6125              cmp     #2, r5
  FFF4C0E6  201B              beq.b   loc_FFF4C101  ; XREF OUT: 0xFFF4C101:loc_FFF4C101
  FFF4C0E8  6155              cmp     #5, r5
  FFF4C0EA  2025              beq.b   loc_FFF4C10F  ; XREF OUT: 0xFFF4C10F:loc_FFF4C10F
  FFF4C0EC  2E63              bra.b   loc_FFF4C14F  ; XREF OUT: 0xFFF4C14F:loc_FFF4C14F
loc_FFF4C0EE:
  ; XREF IN: 0xFFF4C0DE(Code_Near_Jump)
  FFF4C0EE  EF02              mov.l   sp, r2
  FFF4C0F0  FB12D0D50000      mov.l   #byte_D5D0, r1  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF4C0F6  2E13              bra.b   loc_FFF4C109  ; XREF OUT: 0xFFF4C109:loc_FFF4C109
loc_FFF4C0F8:
  ; XREF IN: 0xFFF4C0E2(Code_Near_Jump)
  FFF4C0F8  EF02              mov.l   sp, r2
  FFF4C0FA  FB12D7D50000      mov.l   #byte_D5D7, r1  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4C100  09                bra.s   loc_FFF4C109  ; XREF OUT: 0xFFF4C109:loc_FFF4C109
loc_FFF4C101:
  ; XREF IN: 0xFFF4C0E6(Code_Near_Jump)
  FFF4C101  EF02              mov.l   sp, r2
  FFF4C103  FB12DED50000      mov.l   #byte_D5DE, r1  ; XREF OUT: 0x0000D5DE:byte_D5DE
loc_FFF4C109:
  ; XREF IN: 0xFFF4C0F6(Code_Near_Jump), 0xFFF4C100(Code_Near_Jump)
  FFF4C109  0501BA00          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF4C10D  2E42              bra.b   loc_FFF4C14F  ; XREF OUT: 0xFFF4C14F:loc_FFF4C14F
loc_FFF4C10F:
  ; XREF IN: 0xFFF4C0EA(Code_Near_Jump)
  FFF4C10F  710108            add     #14h+var_C, sp, r1
  FFF4C112  66C3              mov.l   #0Ch, r3
  FFF4C114  754220            mov.l   #20h, r2 ; ' '
  FFF4C117  7F88              sstr.b
  FFF4C119  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF4C11F  5C45              movu.w  [r4], r5
  FFF4C121  710108            add     #14h+var_C, sp, r1
  FFF4C124  5B52              movu.b  r5, r2
  FFF4C126  05A72D00          bsr.a   sub_FFF4EECD  ; XREF OUT: 0xFFF4EECD:sub_FFF4EECD
  FFF4C12A  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF4C130  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF4C136  5C44              movu.w  [r4], r4
  FFF4C138  B059              movu.b  1[r5], r1
  FFF4C13A  4714              cmp     r1, r4
  FFF4C13C  18                bne.s   loc_FFF4C144  ; XREF OUT: 0xFFF4C144:loc_FFF4C144
  FFF4C13D  710208            add     #14h+var_C, sp, r2
  FFF4C140  05152400          bsr.a   sub_FFF4E555  ; XREF OUT: 0xFFF4E555:sub_FFF4E555
loc_FFF4C144:
  ; XREF IN: 0xFFF4C13C(Code_Near_Jump)
  FFF4C144  FB5222340000      mov.l   #byte_3422, r5  ; XREF OUT: 0x00003422:byte_3422
  FFF4C14A  5C51              movu.w  [r5], r1
  FFF4C14C  390EFC            bsr.w   sub_FFF4BD5A  ; XREF OUT: 0xFFF4BD5A:sub_FFF4BD5A
loc_FFF4C14F:
  ; XREF IN: 0xFFF4C0EC(Code_Near_Jump), 0xFFF4C10D(Code_Near_Jump)
  FFF4C14F  6601              mov.l   #0, r1
  FFF4C151  0508C6FD          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF4C155  05AA2DFF          bsr.a   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF
  FFF4C159  6705              rtsd    #5
