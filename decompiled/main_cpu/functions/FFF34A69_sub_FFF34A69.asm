; ============================================================================
; Function: sub_FFF34A69
; Address:  0xFFF34A69 - 0xFFF34AA5 (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E76 (sub_FFF28C7C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF34AA5 (sub_FFF34AA5) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Jump]
; ============================================================================

sub_FFF34A69:
  ; XREF IN: 0xFFF28E76(Code_Near_Call)
  FFF34A69  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF34A6F  5845              movu.b  [r4], r5
  FFF34A71  6125              cmp     #2, r5
  FFF34A73  2131              bne.b   loc_FFF34AA4  ; XREF OUT: 0xFFF34AA4:loc_FFF34AA4
  FFF34A75  FB3289AF0000      mov.l   #byte_AF89, r3  ; XREF OUT: 0x0000AF89:byte_AF89
  FFF34A7B  5835              movu.b  [r3], r5
  FFF34A7D  6105              cmp     #0, r5
  FFF34A7F  2017              beq.b   loc_FFF34A96  ; XREF OUT: 0xFFF34A96:loc_FFF34A96
  FFF34A81  FB52A8B50000      mov.l   #byte_B5A8, r5  ; XREF OUT: 0x0000B5A8:byte_B5A8
  FFF34A87  5855              movu.b  [r5], r5
  FFF34A89  6105              cmp     #0, r5
  FFF34A8B  2119              bne.b   loc_FFF34AA4  ; XREF OUT: 0xFFF34AA4:loc_FFF34AA4
  FFF34A8D  391800            bsr.w   sub_FFF34AA5  ; XREF OUT: 0xFFF34AA5:sub_FFF34AA5
  FFF34A90  6631              mov.l   #3, r1
  FFF34A92  043E11FD          bra.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF34A96:
  ; XREF IN: 0xFFF34A7F(Code_Near_Jump)
  FFF34A96  FB52A8B50000      mov.l   #byte_B5A8, r5  ; XREF OUT: 0x0000B5A8:byte_B5A8
  FFF34A9C  5855              movu.b  [r5], r5
  FFF34A9E  6145              cmp     #4, r5
  FFF34AA0  1C                bne.s   loc_FFF34AA4  ; XREF OUT: 0xFFF34AA4:loc_FFF34AA4
  FFF34AA1  F83401            mov.b   #1, [r3]
loc_FFF34AA4:
  ; XREF IN: 0xFFF34A73(Code_Near_Jump), 0xFFF34A8B(Code_Near_Jump), 0xFFF34AA0(Code_Near_Jump)
  FFF34AA4  02                rts
