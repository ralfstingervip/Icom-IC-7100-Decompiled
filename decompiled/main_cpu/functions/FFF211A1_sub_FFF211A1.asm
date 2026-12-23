; ============================================================================
; Function: sub_FFF211A1
; Address:  0xFFF211A1 - 0xFFF211C6 (size=37 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
; ============================================================================

sub_FFF211A1:
  ; XREF IN: 0xFFF21190(Data_Offset)
  FFF211A1  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF211A7  FCE85F            bnot    #2, [r5].b
  FFF211AA  F452              btst    #2, [r5].b
  FFF211AC  14                beq.s   loc_FFF211B0  ; XREF OUT: 0xFFF211B0:loc_FFF211B0
  FFF211AD  6665              mov.l   #6, r5
  FFF211AF  0B                bra.s   loc_FFF211B2  ; XREF OUT: 0xFFF211B2:loc_FFF211B2
loc_FFF211B0:
  ; XREF IN: 0xFFF211AC(Code_Near_Jump)
  FFF211B0  6675              mov.l   #7, r5
loc_FFF211B2:
  ; XREF IN: 0xFFF211AF(Code_Near_Jump)
  FFF211B2  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF211B8  C345              mov.b   r5, [r4]
  FFF211BA  754264            mov.l   #64h, r2 ; 'd'
  FFF211BD  6651              mov.l   #5, r1
  FFF211BF  05203D00          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF211C3  6601              mov.l   #0, r1
  FFF211C5  02                rts
