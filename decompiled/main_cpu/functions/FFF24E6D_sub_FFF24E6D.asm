; ============================================================================
; Function: sub_FFF24E6D
; Address:  0xFFF24E6D - 0xFFF24E94 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E27 (sub_FFF28C7C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF489D3 (sub_FFF489D3) [Code_Near_Call]
;   -> 0xFFF489DF (sub_FFF489DF) [Code_Near_Call]
; ============================================================================

sub_FFF24E6D:
  ; XREF IN: 0xFFF28E27(Code_Near_Call)
  FFF24E6D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF24E73  B94D              movu.w  0Ah[r4], r5
  FFF24E75  755577            cmp     #77h, r5 ; 'w'
  FFF24E78  17                beq.s   loc_FFF24E7F  ; XREF OUT: 0xFFF24E7F:loc_FFF24E7F
  FFF24E79  755579            cmp     #79h, r5 ; 'y'
  FFF24E7C  10                beq.s   loc_FFF24E84  ; XREF OUT: 0xFFF24E84:loc_FFF24E84
  FFF24E7D  2E16              bra.b   loc_FFF24E93  ; XREF OUT: 0xFFF24E93:loc_FFF24E93
loc_FFF24E7F:
  ; XREF IN: 0xFFF24E78(Code_Near_Jump)
  FFF24E7F  05543B02          bsr.a   sub_FFF489D3  ; XREF OUT: 0xFFF489D3:sub_FFF489D3
  FFF24E83  0D                bra.s   loc_FFF24E88  ; XREF OUT: 0xFFF24E88:loc_FFF24E88
loc_FFF24E84:
  ; XREF IN: 0xFFF24E7C(Code_Near_Jump)
  FFF24E84  055B3B02          bsr.a   sub_FFF489DF  ; XREF OUT: 0xFFF489DF:sub_FFF489DF
loc_FFF24E88:
  ; XREF IN: 0xFFF24E83(Code_Near_Jump)
  FFF24E88  6101              cmp     #0, r1
  FFF24E8A  11                beq.s   loc_FFF24E93  ; XREF OUT: 0xFFF24E93:loc_FFF24E93
  FFF24E8B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF24E91  F054              bset    #4, [r5].b
loc_FFF24E93:
  ; XREF IN: 0xFFF24E7D(Code_Near_Jump), 0xFFF24E8A(Code_Near_Jump)
  FFF24E93  02                rts
