; ============================================================================
; Function: sub_FFF31894
; Address:  0xFFF31894 - 0xFFF318CA (size=54 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Call]
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EAE8: 'DESTINATION'
; ============================================================================

sub_FFF31894:
  ; XREF IN: 0xFFF81BAC(Data_Offset)
  FFF31894  392FCE            bsr.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
  FFF31897  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF3189D  F457              btst    #7, [r5].b
  FFF3189F  202A              beq.b   loc_FFF318C9  ; XREF OUT: 0xFFF318C9:loc_FFF318C9
  FFF318A1  39DAA5            bsr.w   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF318A4  6101              cmp     #0, r1
  FFF318A6  2113              bne.b   loc_FFF318B9  ; XREF OUT: 0xFFF318B9:loc_FFF318B9
  FFF318A8  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF318AE  FB22E8EAF9FF      mov.l   #aDestination, r2; "DESTINATION"  ; XREF OUT: 0xFFF9EAE8:aDestination
  FFF318B4  66B3              mov.l   #0Bh, r3
  FFF318B6  7F8F              smovf
  FFF318B8  02                rts
loc_FFF318B9:
  ; XREF IN: 0xFFF318A6(Code_Near_Jump)
  FFF318B9  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF318BF  FB22F4EAF9FF      mov.l   #unk_FFF9EAF4, r2  ; XREF OUT: 0xFFF9EAF4:unk_FFF9EAF4
  FFF318C5  6663              mov.l   #6, r3
  FFF318C7  7F8F              smovf
loc_FFF318C9:
  ; XREF IN: 0xFFF3189F(Code_Near_Jump)
  FFF318C9  02                rts
