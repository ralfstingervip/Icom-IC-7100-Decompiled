; ============================================================================
; Function: sub_FFF76F5E
; Address:  0xFFF76F5E - 0xFFF76F8C (size=46 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF76D24 (sub_FFF76D24) [Code_Near_Call]
;   -> 0xFFF76DE7 (sub_FFF76DE7) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF76F5E:
  FFF76F5E  6E67              pushm   r6-r7
  FFF76F60  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76F66  EC47              mov.l   [r4], r7
  FFF76F68  EF16              mov.l   r1, r6
  FFF76F6A  EC71              mov.l   [r7], r1
  FFF76F6C  05C93500          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF76F70  EF61              mov.l   r6, r1
  FFF76F72  39B2FD            bsr.w   sub_FFF76D24  ; XREF OUT: 0xFFF76D24:sub_FFF76D24
  FFF76F75  FB6AF3B9          mov.l   #-460Dh, r6
  FFF76F79  6101              cmp     #0, r1
  FFF76F7B  16                beq.s   loc_FFF76F81  ; XREF OUT: 0xFFF76F81:loc_FFF76F81
  FFF76F7C  396BFE            bsr.w   sub_FFF76DE7  ; XREF OUT: 0xFFF76DE7:sub_FFF76DE7
  FFF76F7F  EF16              mov.l   r1, r6
loc_FFF76F81:
  ; XREF IN: 0xFFF76F7B(Code_Near_Jump)
  FFF76F81  EC71              mov.l   [r7], r1
  FFF76F83  05C83500          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF76F87  EF61              mov.l   r6, r1
  FFF76F89  3F6702            rtsd    #8, r6-r7
