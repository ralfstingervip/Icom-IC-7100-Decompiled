; ============================================================================
; Function: sub_FFF7788A
; Address:  0xFFF7788A - 0xFFF778DB (size=81 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7255C (sub_FFF7254A) [Code_Near_Call]
;   <- 0xFFF725CA (sub_FFF725A8) [Code_Near_Call]
; ============================================================================

sub_FFF7788A:
  ; XREF IN: 0xFFF7255C(Code_Near_Call), 0xFFF725CA(Code_Near_Call)
  FFF7788A  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF77890  EC45              mov.l   [r4], r5
  FFF77892  AC53              mov.l   40h[r5], r3
  FFF77894  FB52F87EF8FF      mov.l   #unk_FFF87EF8, r5  ; XREF OUT: 0xFFF87EF8:unk_FFF87EF8
  FFF7789A  A9D4              mov.l   18h[r5], r4
  FFF7789C  AC9D              mov.l   4Ch[r1], r5
  FFF7789E  6014              sub     #1, r4
  FFF778A0  5324              and     r2, r4
  FFF778A2  6C24              shll    #2, r4
  FFF778A4  4B43              add     r4, r3
  FFF778A6  6105              cmp     #0, r5
  FFF778A8  201F              beq.b   loc_FFF778C7  ; XREF OUT: 0xFFF778C7:loc_FFF778C7
  FFF778AA  AC1C              mov.l   44h[r1], r4
  FFF778AC  AC95              mov.l   48h[r1], r5
  FFF778AE  6104              cmp     #0, r4
  FFF778B0  17                beq.s   loc_FFF778B7  ; XREF OUT: 0xFFF778B7:loc_FFF778B7
  FFF778B1  A4C5              mov.l   r5, 48h[r4]
  FFF778B3  AC1C              mov.l   44h[r1], r4
  FFF778B5  AC95              mov.l   48h[r1], r5
loc_FFF778B7:
  ; XREF IN: 0xFFF778B0(Code_Near_Jump)
  FFF778B7  6105              cmp     #0, r5
  FFF778B9  14                beq.s   loc_FFF778BD  ; XREF OUT: 0xFFF778BD:loc_FFF778BD
  FFF778BA  A45C              mov.l   r4, 44h[r5]
  FFF778BC  0D                bra.s   loc_FFF778C1  ; XREF OUT: 0xFFF778C1:loc_FFF778C1
loc_FFF778BD:
  ; XREF IN: 0xFFF778B9(Code_Near_Jump)
  FFF778BD  AC9D              mov.l   4Ch[r1], r5
  FFF778BF  E354              mov.l   r4, [r5]
loc_FFF778C1:
  ; XREF IN: 0xFFF778BC(Code_Near_Jump)
  FFF778C1  3E9100            mov.l   #0, 44h[r1]
  FFF778C4  3E9200            mov.l   #0, 48h[r1]
loc_FFF778C7:
  ; XREF IN: 0xFFF778A8(Code_Near_Jump)
  FFF778C7  A112              mov.l   r2, 10h[r1]
  FFF778C9  A49B              mov.l   r3, 4Ch[r1]
  FFF778CB  3E9200            mov.l   #0, 48h[r1]
  FFF778CE  E43111            mov.l   [r3], 44h[r1]
  FFF778D1  E331              mov.l   r1, [r3]
  FFF778D3  AC1D              mov.l   44h[r1], r5
  FFF778D5  6105              cmp     #0, r5
  FFF778D7  13                beq.s   loc_FFF778DA  ; XREF OUT: 0xFFF778DA:loc_FFF778DA
  FFF778D8  A4D1              mov.l   r1, 48h[r5]
loc_FFF778DA:
  ; XREF IN: 0xFFF778D7(Code_Near_Jump)
  FFF778DA  02                rts
