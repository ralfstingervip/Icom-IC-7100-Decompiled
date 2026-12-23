; ============================================================================
; Function: sub_FFF6B062
; Address:  0xFFF6B062 - 0xFFF6B0A5 (size=67 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF6B365 (sub_FFF6B365) [Code_Near_Call]
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Jump]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF6B062:
  ; XREF IN: 0xFFF7FBDC(Data_Offset)
  FFF6B062  FB420C210000      mov.l   #byte_210C, r4  ; XREF OUT: 0x0000210C:byte_210C
  FFF6B068  EC45              mov.l   [r4], r5
  FFF6B06A  6105              cmp     #0, r5
  FFF6B06C  2B38              ble.b   loc_FFF6B0A4  ; XREF OUT: 0xFFF6B0A4:loc_FFF6B0A4
  FFF6B06E  754114            mov.l   #14h, r1
  FFF6B071  39F402            bsr.w   sub_FFF6B365  ; XREF OUT: 0xFFF6B365:sub_FFF6B365
  FFF6B074  394C03            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6B077  6101              cmp     #0, r1
  FFF6B079  14                beq.s   loc_FFF6B07D  ; XREF OUT: 0xFFF6B07D:loc_FFF6B07D
  FFF6B07A  387903            bra.w   sub_FFF6B3F3  ; XREF OUT: 0xFFF6B3F3:sub_FFF6B3F3
loc_FFF6B07D:
  ; XREF IN: 0xFFF6B079(Code_Near_Jump)
  FFF6B07D  FB5222340000      mov.l   #byte_3422, r5  ; XREF OUT: 0x00003422:byte_3422
  FFF6B083  5C54              movu.w  [r5], r4
  FFF6B085  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF6B08B  5855              movu.b  [r5], r5
  FFF6B08D  754135            mov.l   #35h, r1 ; '5'
  FFF6B090  4B45              add     r4, r5
  FFF6B092  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6B098  D345              mov.w   r5, [r4]
  FFF6B09A  5F55              movu.w  r5, r5
  FFF6B09C  6A25              shar    #2, r5
  FFF6B09E  904D              mov.w   r5, 2[r4]
  FFF6B0A0  044D10FD          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF6B0A4:
  ; XREF IN: 0xFFF6B06C(Code_Near_Jump)
  FFF6B0A4  02                rts
