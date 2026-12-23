; ============================================================================
; Function: sub_FFF3B93D
; Address:  0xFFF3B93D - 0xFFF3B965 (size=40 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF53E99 (sub_FFF53E99) [Code_Near_Call]
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF3B0D7 (sub_FFF3B0D7) [Code_Near_Jump]
; ============================================================================

sub_FFF3B93D:
  ; XREF IN: 0xFFF86E98(Data_Offset)
  FFF3B93D  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B943  5845              movu.b  [r4], r5
  FFF3B945  6105              cmp     #0, r5
  FFF3B947  211B              bne.b   loc_FFF3B962  ; XREF OUT: 0xFFF3B962:loc_FFF3B962
  FFF3B949  05508501          bsr.a   sub_FFF53E99  ; XREF OUT: 0xFFF53E99:sub_FFF53E99
  FFF3B94D  6131              cmp     #3, r1
  FFF3B94F  12                beq.s   loc_FFF3B959  ; XREF OUT: 0xFFF3B959:loc_FFF3B959
  FFF3B950  6141              cmp     #4, r1
  FFF3B952  17                beq.s   loc_FFF3B959  ; XREF OUT: 0xFFF3B959:loc_FFF3B959
  FFF3B953  6151              cmp     #5, r1
  FFF3B955  14                beq.s   loc_FFF3B959  ; XREF OUT: 0xFFF3B959:loc_FFF3B959
  FFF3B956  6161              cmp     #6, r1
  FFF3B958  1C                bne.s   loc_FFF3B95C  ; XREF OUT: 0xFFF3B95C:loc_FFF3B95C
loc_FFF3B959:
  ; XREF IN: 0xFFF3B94F(Code_Near_Jump), 0xFFF3B952(Code_Near_Jump), 0xFFF3B955(Code_Near_Jump)
  FFF3B959  6611              mov.l   #1, r1
  FFF3B95B  0B                bra.s   loc_FFF3B95E  ; XREF OUT: 0xFFF3B95E:loc_FFF3B95E
loc_FFF3B95C:
  ; XREF IN: 0xFFF3B958(Code_Near_Jump)
  FFF3B95C  6601              mov.l   #0, r1
loc_FFF3B95E:
  ; XREF IN: 0xFFF3B95B(Code_Near_Jump)
  FFF3B95E  051DFFFE          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
loc_FFF3B962:
  ; XREF IN: 0xFFF3B947(Code_Near_Jump)
  FFF3B962  3875F7            bra.w   sub_FFF3B0D7  ; XREF OUT: 0xFFF3B0D7:sub_FFF3B0D7
