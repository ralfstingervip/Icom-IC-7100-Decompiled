; ============================================================================
; Function: sub_FFF17B50
; Address:  0xFFF17B50 - 0xFFF17B85 (size=53 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF17A91 (sub_FFF17A88) [Code_Near_Call]
;   <- 0xFFF17C17 (sub_FFF17B95) [Code_Near_Call]
;   <- 0xFFF17D50 (sub_FFF17D3C) [Code_Near_Call]
;   <- 0xFFF17EBE (sub_FFF17E1C) [Code_Near_Call]
;   <- 0xFFF23531 (sub_FFF2351D) [Code_Near_Call]
;   <- 0xFFF3CC85 (sub_FFF3CC85) [Code_Near_Jump]
; ============================================================================

sub_FFF17B50:
  ; XREF IN: 0xFFF17A91(Code_Near_Call), 0xFFF17C17(Code_Near_Call), 0xFFF17D50(Code_Near_Call), 0xFFF17EBE(Code_Near_Call), 0xFFF23531(Code_Near_Call), 0xFFF3CC85(Code_Near_Jump)
  FFF17B50  FB525EA80000      mov.l   #byte_A85E, r5  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF17B56  F456              btst    #6, [r5].b
  FFF17B58  201C              beq.b   loc_FFF17B74  ; XREF OUT: 0xFFF17B74:loc_FFF17B74
  FFF17B5A  FB525BA80000      mov.l   #byte_A85B, r5  ; XREF OUT: 0x0000A85B:byte_A85B
  FFF17B60  5854              movu.b  [r5], r4
  FFF17B62  FB3259A80000      mov.l   #byte_A859, r3  ; XREF OUT: 0x0000A859:byte_A859
  FFF17B68  4434              cmp     [r3], r4
  FFF17B6A  1A                bne.s   loc_FFF17B74  ; XREF OUT: 0xFFF17B74:loc_FFF17B74
  FFF17B6B  FB42D62C0000      mov.l   #byte_2CD6, r4  ; XREF OUT: 0x00002CD6:byte_2CD6
  FFF17B71  5C45              movu.w  [r4], r5
  FFF17B73  09                bra.s   loc_FFF17B7C  ; XREF OUT: 0xFFF17B7C:loc_FFF17B7C
loc_FFF17B74:
  ; XREF IN: 0xFFF17B58(Code_Near_Jump), 0xFFF17B6A(Code_Near_Jump)
  FFF17B74  FB42FAC30000      mov.l   #byte_C3FA, r4  ; XREF OUT: 0x0000C3FA:byte_C3FA
  FFF17B7A  5C45              movu.w  [r4], r5
loc_FFF17B7C:
  ; XREF IN: 0xFFF17B73(Code_Near_Jump)
  FFF17B7C  FB42CE2C0000      mov.l   #byte_2CCE, r4  ; XREF OUT: 0x00002CCE:byte_2CCE
  FFF17B82  D345              mov.w   r5, [r4]
  FFF17B84  02                rts
