; ============================================================================
; Function: sub_FFF3B63F
; Address:  0xFFF3B63F - 0xFFF3B68B (size=76 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF4B353 (sub_FFF4B353) [Code_Near_Call]
;   -> 0xFFF4B3E8 (sub_FFF4B3E8) [Code_Near_Call]
;   -> 0xFFF548F6 (sub_FFF548F6) [Code_Near_Call]
;   -> 0xFFF54CBF (sub_FFF54CBF) [Code_Near_Call]
;   -> 0xFFF54920 (sub_FFF54920) [Code_Near_Call]
;   -> 0xFFF5498B (sub_FFF5498B) [Code_Near_Jump]
; ============================================================================

sub_FFF3B63F:
  ; XREF IN: 0xFFF86BF8(Data_Offset)
  FFF3B63F  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B645  5845              movu.b  [r4], r5
  FFF3B647  6105              cmp     #0, r5
  FFF3B649  2141              bne.b   loc_FFF3B68A  ; XREF OUT: 0xFFF3B68A:loc_FFF3B68A
  FFF3B64B  0508FD00          bsr.a   sub_FFF4B353  ; XREF OUT: 0xFFF4B353:sub_FFF4B353
  FFF3B64F  FB12E8340000      mov.l   #byte_34E8, r1  ; XREF OUT: 0x000034E8:byte_34E8
  FFF3B655  0593FD00          bsr.a   sub_FFF4B3E8  ; XREF OUT: 0xFFF4B3E8:sub_FFF4B3E8
  FFF3B659  6101              cmp     #0, r1
  FFF3B65B  2027              beq.b   loc_FFF3B682  ; XREF OUT: 0xFFF3B682:loc_FFF3B682
  FFF3B65D  FB12EC340000      mov.l   #byte_34EC, r1  ; XREF OUT: 0x000034EC:byte_34EC
  FFF3B663  0585FD00          bsr.a   sub_FFF4B3E8  ; XREF OUT: 0xFFF4B3E8:sub_FFF4B3E8
  FFF3B667  6101              cmp     #0, r1
  FFF3B669  2019              beq.b   loc_FFF3B682  ; XREF OUT: 0xFFF3B682:loc_FFF3B682
  FFF3B66B  FB22EC340000      mov.l   #byte_34EC, r2  ; XREF OUT: 0x000034EC:byte_34EC
  FFF3B671  FB12E8340000      mov.l   #byte_34E8, r1  ; XREF OUT: 0x000034E8:byte_34E8
  FFF3B677  057F9201          bsr.a   sub_FFF548F6  ; XREF OUT: 0xFFF548F6:sub_FFF548F6
  FFF3B67B  6611              mov.l   #1, r1
  FFF3B67D  05429601          bsr.a   sub_FFF54CBF  ; XREF OUT: 0xFFF54CBF:sub_FFF54CBF
  FFF3B681  0D                bra.s   loc_FFF3B686  ; XREF OUT: 0xFFF3B686:loc_FFF3B686
loc_FFF3B682:
  ; XREF IN: 0xFFF3B65B(Code_Near_Jump), 0xFFF3B669(Code_Near_Jump)
  FFF3B682  059E9201          bsr.a   sub_FFF54920  ; XREF OUT: 0xFFF54920:sub_FFF54920
loc_FFF3B686:
  ; XREF IN: 0xFFF3B681(Code_Near_Jump)
  FFF3B686  04059301          bra.a   sub_FFF5498B  ; XREF OUT: 0xFFF5498B:sub_FFF5498B
loc_FFF3B68A:
  ; XREF IN: 0xFFF3B649(Code_Near_Jump)
  FFF3B68A  02                rts
