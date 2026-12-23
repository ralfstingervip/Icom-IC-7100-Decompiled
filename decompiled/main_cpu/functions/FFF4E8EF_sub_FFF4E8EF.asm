; ============================================================================
; Function: sub_FFF4E8EF
; Address:  0xFFF4E8EF - 0xFFF4E912 (size=35 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4E914 (sub_FFF4E912) [Code_Near_Call]
;   <- 0xFFF4EAD6 (sub_FFF4E93D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF36ECD (sub_FFF36ECD) [Code_Near_Call]
; ============================================================================

sub_FFF4E8EF:
  ; XREF IN: 0xFFF4E914(Code_Near_Call), 0xFFF4EAD6(Code_Near_Call)
  FFF4E8EF  7EA6              push.l  r6
  FFF4E8F1  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4E8F7  B94D              movu.w  0Ah[r4], r5
  FFF4E8F9  6606              mov.l   #0, r6
  FFF4E8FB  755524            cmp     #24h, r5 ; '$'
  FFF4E8FE  2B06              ble.b   loc_FFF4E904  ; XREF OUT: 0xFFF4E904:loc_FFF4E904
  FFF4E900  755577            cmp     #77h, r5 ; 'w'
  FFF4E903  18                bne.s   loc_FFF4E90B  ; XREF OUT: 0xFFF4E90B:loc_FFF4E90B
loc_FFF4E904:
  ; XREF IN: 0xFFF4E8FE(Code_Near_Jump)
  FFF4E904  05C985FE          bsr.a   sub_FFF36ECD  ; XREF OUT: 0xFFF36ECD:sub_FFF36ECD
  FFF4E908  61B1              cmp     #0Bh, r1
  FFF4E90A  1B                bne.s   loc_FFF4E90D  ; XREF OUT: 0xFFF4E90D:loc_FFF4E90D
loc_FFF4E90B:
  ; XREF IN: 0xFFF4E903(Code_Near_Jump)
  FFF4E90B  6616              mov.l   #1, r6
loc_FFF4E90D:
  ; XREF IN: 0xFFF4E90A(Code_Near_Jump)
  FFF4E90D  EF61              mov.l   r6, r1
  FFF4E90F  3F6601            rtsd    #4, r6-r6
