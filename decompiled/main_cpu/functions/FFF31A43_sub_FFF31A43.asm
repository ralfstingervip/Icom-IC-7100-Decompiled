; ============================================================================
; Function: sub_FFF31A43
; Address:  0xFFF31A43 - 0xFFF31A76 (size=51 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Call]
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
; ============================================================================

sub_FFF31A43:
  ; XREF IN: 0xFFF81A7C(Data_Offset)
  FFF31A43  7100F0            add     #-10h, sp, sp
  FFF31A46  FB2211EDF9FF      mov.l   #unk_FFF9ED11, r2  ; XREF OUT: 0xFFF9ED11:unk_FFF9ED11
  FFF31A4C  EF01              mov.l   sp, r1
  FFF31A4E  754310            mov.l   #10h, r3
  FFF31A51  7F8F              smovf
  FFF31A53  3970CC            bsr.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
  FFF31A56  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF31A5C  F457              btst    #7, [r5].b
  FFF31A5E  2016              beq.b   loc_FFF31A74  ; XREF OUT: 0xFFF31A74:loc_FFF31A74
  FFF31A60  391BA4            bsr.w   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF31A63  FDC315            shll    #3, r1, r5
  FFF31A66  4B05              add     sp, r5
  FFF31A68  EC52              mov.l   [r5], r2
  FFF31A6A  B153              movu.b  4[r5], r3
  FFF31A6C  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF31A72  7F8F              smovf
loc_FFF31A74:
  ; XREF IN: 0xFFF31A5E(Code_Near_Jump)
  FFF31A74  6704              rtsd    #4
