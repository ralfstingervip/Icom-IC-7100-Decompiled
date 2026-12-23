; ============================================================================
; Function: sub_FFF0832A
; Address:  0xFFF0832A - 0xFFF08385 (size=91 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF082E7 (sub_FFF082E7) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF20E56 (sub_FFF20E56) [Code_Near_Call]
; ============================================================================

sub_FFF0832A:
  ; XREF IN: 0xFFF7D764(Data_Offset)
  FFF0832A  6E67              pushm   r6-r7
  FFF0832C  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF08332  B0D1              movu.b  2[r5], r1
  FFF08334  6626              mov.l   #2, r6
  FFF08336  39B1FF            bsr.w   sub_FFF082E7  ; XREF OUT: 0xFFF082E7:sub_FFF082E7
  FFF08339  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF0833F  5A45B105          movu.b  5B1h[r4], r5
  FFF08343  EF17              mov.l   r1, r7
  FFF08345  6105              cmp     #0, r5
  FFF08347  2139              bne.b   loc_FFF08380  ; XREF OUT: 0xFFF08380:loc_FFF08380
  FFF08349  0561B203          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0834D  6101              cmp     #0, r1
  FFF0834F  2131              bne.b   loc_FFF08380  ; XREF OUT: 0xFFF08380:loc_FFF08380
  FFF08351  61C7              cmp     #0Ch, r7
  FFF08353  2A2D              bgt.b   loc_FFF08380  ; XREF OUT: 0xFFF08380:loc_FFF08380
  FFF08355  6601              mov.l   #0, r1
  FFF08357  6107              cmp     #0, r7
  FFF08359  2021              beq.b   loc_FFF0837A  ; XREF OUT: 0xFFF0837A:loc_FFF0837A
  FFF0835B  6621              mov.l   #2, r1
  FFF0835D  61C7              cmp     #0Ch, r7
  FFF0835F  201B              beq.b   loc_FFF0837A  ; XREF OUT: 0xFFF0837A:loc_FFF0837A
  FFF08361  057C5301          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF08365  6017              sub     #1, r7
  FFF08367  FB5277C10000      mov.l   #byte_C177, r5  ; XREF OUT: 0x0000C177:byte_C177
  FFF0836D  FE0157            mov.b   r7, [r1, r5]
  FFF08370  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF08376  F054              bset    #4, [r5].b
  FFF08378  6611              mov.l   #1, r1
loc_FFF0837A:
  ; XREF IN: 0xFFF08359(Code_Near_Jump), 0xFFF0835F(Code_Near_Jump)
  FFF0837A  05DC8A01          bsr.a   sub_FFF20E56  ; XREF OUT: 0xFFF20E56:sub_FFF20E56
  FFF0837E  6606              mov.l   #0, r6
loc_FFF08380:
  ; XREF IN: 0xFFF08347(Code_Near_Jump), 0xFFF0834F(Code_Near_Jump), 0xFFF08353(Code_Near_Jump)
  FFF08380  EF61              mov.l   r6, r1
  FFF08382  3F6702            rtsd    #8, r6-r7
