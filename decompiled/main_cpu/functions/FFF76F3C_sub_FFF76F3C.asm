; ============================================================================
; Function: sub_FFF76F3C
; Address:  0xFFF76F3C - 0xFFF76F5E (size=34 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF76DE7 (sub_FFF76DE7) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF76F3C:
  FFF76F3C  6E67              pushm   r6-r7
  FFF76F3E  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76F44  EC47              mov.l   [r4], r7
  FFF76F46  EC71              mov.l   [r7], r1
  FFF76F48  05ED3500          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF76F4C  6601              mov.l   #0, r1
  FFF76F4E  3999FE            bsr.w   sub_FFF76DE7  ; XREF OUT: 0xFFF76DE7:sub_FFF76DE7
  FFF76F51  EF16              mov.l   r1, r6
  FFF76F53  EC71              mov.l   [r7], r1
  FFF76F55  05F63500          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF76F59  EF61              mov.l   r6, r1
  FFF76F5B  3F6702            rtsd    #8, r6-r7
