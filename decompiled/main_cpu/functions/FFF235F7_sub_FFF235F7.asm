; ============================================================================
; Function: sub_FFF235F7
; Address:  0xFFF235F7 - 0xFFF23636 (size=63 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF235F7:
  ; XREF IN: 0xFFF7F654(Data_Offset)
  FFF235F7  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF235FD  B251              movu.b  8[r5], r1
  FFF235FF  64F1              and     #0Fh, r1
  FFF23601  0578AEFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF23605  EF15              mov.l   r1, r5
  FFF23607  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF2360D  6145              cmp     #4, r5
  FFF2360F  201B              beq.b   loc_FFF2362A  ; XREF OUT: 0xFFF2362A:loc_FFF2362A
  FFF23611  6155              cmp     #5, r5
  FFF23613  2017              beq.b   loc_FFF2362A  ; XREF OUT: 0xFFF2362A:loc_FFF2362A
  FFF23615  6165              cmp     #6, r5
  FFF23617  2013              beq.b   loc_FFF2362A  ; XREF OUT: 0xFFF2362A:loc_FFF2362A
  FFF23619  FB223636F2FF      mov.l   #sub_FFF23636, r2  ; XREF OUT: 0xFFF23636:sub_FFF23636
  FFF2361F  6604              mov.l   #0, r4
  FFF23621  7543C8            mov.l   #-38h, r3
  FFF23624  392CB6            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23627  6611              mov.l   #1, r1
  FFF23629  02                rts
loc_FFF2362A:
  ; XREF IN: 0xFFF2360F(Code_Near_Jump), 0xFFF23613(Code_Near_Jump), 0xFFF23617(Code_Near_Jump)
  FFF2362A  6602              mov.l   #0, r2
  FFF2362C  6614              mov.l   #1, r4
  FFF2362E  EF23              mov.l   r2, r3
  FFF23630  3920B6            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23633  6621              mov.l   #2, r1
  FFF23635  02                rts
