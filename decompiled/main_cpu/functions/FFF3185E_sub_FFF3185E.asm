; ============================================================================
; Function: sub_FFF3185E
; Address:  0xFFF3185E - 0xFFF31894 (size=54 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF31819 (sub_FFF31819) [Code_Near_Call]
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EAE8: 'DESTINATION'
; ============================================================================

sub_FFF3185E:
  ; XREF IN: 0xFFF81BA4(Data_Offset)
  FFF3185E  39BBFF            bsr.w   sub_FFF31819  ; XREF OUT: 0xFFF31819:sub_FFF31819
  FFF31861  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF31867  F457              btst    #7, [r5].b
  FFF31869  202A              beq.b   loc_FFF31893  ; XREF OUT: 0xFFF31893:loc_FFF31893
  FFF3186B  3910A6            bsr.w   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF3186E  6101              cmp     #0, r1
  FFF31870  2113              bne.b   loc_FFF31883  ; XREF OUT: 0xFFF31883:loc_FFF31883
  FFF31872  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF31878  FB22E8EAF9FF      mov.l   #aDestination, r2; "DESTINATION"  ; XREF OUT: 0xFFF9EAE8:aDestination
  FFF3187E  66B3              mov.l   #0Bh, r3
  FFF31880  7F8F              smovf
  FFF31882  02                rts
loc_FFF31883:
  ; XREF IN: 0xFFF31870(Code_Near_Jump)
  FFF31883  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF31889  FB22F4EAF9FF      mov.l   #unk_FFF9EAF4, r2  ; XREF OUT: 0xFFF9EAF4:unk_FFF9EAF4
  FFF3188F  6663              mov.l   #6, r3
  FFF31891  7F8F              smovf
loc_FFF31893:
  ; XREF IN: 0xFFF31869(Code_Near_Jump)
  FFF31893  02                rts
