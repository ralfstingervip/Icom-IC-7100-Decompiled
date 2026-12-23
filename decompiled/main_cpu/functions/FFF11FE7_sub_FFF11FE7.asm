; ============================================================================
; Function: sub_FFF11FE7
; Address:  0xFFF11FE7 - 0xFFF1204E (size=103 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11F7E (sub_FFF11F21) [Code_Near_Call]
; ============================================================================

sub_FFF11FE7:
  ; XREF IN: 0xFFF11F7E(Code_Near_Call)
  FFF11FE7  FB42362C0000      mov.l   #byte_2C36, r4  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11FED  59452C            movu.b  2Ch[r4], r5
  FFF11FF0  5B11              movu.b  r1, r1
  FFF11FF2  6865              shlr    #6, r5
  FFF11FF4  F5452C            btst    #5, 2Ch[r4].b
  FFF11FF7  1B                bne.s   loc_FFF11FFA  ; XREF OUT: 0xFFF11FFA:loc_FFF11FFA
  FFF11FF8  6605              mov.l   #0, r5
loc_FFF11FFA:
  ; XREF IN: 0xFFF11FF7(Code_Near_Jump)
  FFF11FFA  5B55              movu.b  r5, r5
  FFF11FFC  6115              cmp     #1, r5
  FFF11FFE  17                beq.s   loc_FFF12005  ; XREF OUT: 0xFFF12005:loc_FFF12005
  FFF11FFF  6125              cmp     #2, r5
  FFF12001  200E              beq.b   loc_FFF1200F  ; XREF OUT: 0xFFF1200F:loc_FFF1200F
  FFF12003  2E1A              bra.b   loc_FFF1201D  ; XREF OUT: 0xFFF1201D:loc_FFF1201D
loc_FFF12005:
  ; XREF IN: 0xFFF11FFE(Code_Near_Jump)
  FFF12005  FB32362C0000      mov.l   #byte_2C36, r3  ; XREF OUT: 0x00002C36:byte_2C36
  FFF1200B  3C3302            mov.b   #2, 3[r3]
  FFF1200E  0A                bra.s   loc_FFF12018  ; XREF OUT: 0xFFF12018:loc_FFF12018
loc_FFF1200F:
  ; XREF IN: 0xFFF12001(Code_Near_Jump)
  FFF1200F  FB32362C0000      mov.l   #byte_2C36, r3  ; XREF OUT: 0x00002C36:byte_2C36
  FFF12015  3C3301            mov.b   #1, 3[r3]
loc_FFF12018:
  ; XREF IN: 0xFFF1200E(Code_Near_Jump)
  FFF12018  3D3264            mov.w   #64h, 4[r3] ; 'd'
  FFF1201B  2E0E              bra.b   loc_FFF12029  ; XREF OUT: 0xFFF12029:loc_FFF12029
loc_FFF1201D:
  ; XREF IN: 0xFFF12003(Code_Near_Jump)
  FFF1201D  FB32362C0000      mov.l   #byte_2C36, r3  ; XREF OUT: 0x00002C36:byte_2C36
  FFF12023  3C3300            mov.b   #0, 3[r3]
  FFF12026  3D32C8            mov.w   #-38h, 4[r3]
loc_FFF12029:
  ; XREF IN: 0xFFF1201B(Code_Near_Jump)
  FFF12029  6655              mov.l   #5, r5
  FFF1202B  6101              cmp     #0, r1
  FFF1202D  13                beq.s   loc_FFF12030  ; XREF OUT: 0xFFF12030:loc_FFF12030
  FFF1202E  6615              mov.l   #1, r5
loc_FFF12030:
  ; XREF IN: 0xFFF1202D(Code_Near_Jump)
  FFF12030  80B5              mov.b   r5, 2[r3]
  FFF12032  FB5204370000      mov.l   #byte_3704, r5  ; XREF OUT: 0x00003704:byte_3704
  FFF12038  3D5100            mov.w   #0, 2[r5]
  FFF1203B  6101              cmp     #0, r1
  FFF1203D  2110              bne.b   loc_FFF1204D  ; XREF OUT: 0xFFF1204D:loc_FFF1204D
  FFF1203F  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF12045  593579            movu.b  79h[r3], r5
  FFF12048  6125              cmp     #2, r5
  FFF1204A  1B                bne.s   loc_FFF1204D  ; XREF OUT: 0xFFF1204D:loc_FFF1204D
  FFF1204B  F043              bset    #3, [r4].b
loc_FFF1204D:
  ; XREF IN: 0xFFF1203D(Code_Near_Jump), 0xFFF1204A(Code_Near_Jump)
  FFF1204D  02                rts
