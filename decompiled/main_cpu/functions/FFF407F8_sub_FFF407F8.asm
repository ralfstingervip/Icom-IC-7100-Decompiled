; ============================================================================
; Function: sub_FFF407F8
; Address:  0xFFF407F8 - 0xFFF40898 (size=160 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF409BE (sub_FFF40970) [Code_Near_Call]
;   <- 0xFFF409F5 (sub_FFF409E2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF40898 (sub_FFF40898) [Code_Near_Call]
; ============================================================================

sub_FFF407F8:
  ; XREF IN: 0xFFF409BE(Code_Near_Call), 0xFFF409F5(Code_Near_Call)
  FFF407F8  6E67              pushm   r6-r7
  FFF407FA  FB62340A0000      mov.l   #byte_A34, r6  ; XREF OUT: 0x00000A34:byte_A34
  FFF40800  6607              mov.l   #0, r7
  FFF40802  C767C8            mov.b   r7, 0C8h[r6]
  FFF40805  C76751            mov.b   r7, 51h[r6]
  FFF40808  C76752            mov.b   r7, 52h[r6]
  FFF4080B  398D00            bsr.w   sub_FFF40898  ; XREF OUT: 0xFFF40898:sub_FFF40898
  FFF4080E  596555            movu.b  55h[r6], r5
  FFF40811  6125              cmp     #2, r5
  FFF40813  12                beq.s   loc_FFF4081D  ; XREF OUT: 0xFFF4081D:loc_FFF4081D
  FFF40814  6185              cmp     #8, r5
  FFF40816  17                beq.s   loc_FFF4081D  ; XREF OUT: 0xFFF4081D:loc_FFF4081D
  FFF40817  6135              cmp     #3, r5
  FFF40819  2070              beq.b   loc_FFF40889  ; XREF OUT: 0xFFF40889:loc_FFF40889
  FFF4081B  2E7A              bra.b   loc_FFF40895  ; XREF OUT: 0xFFF40895:loc_FFF40895
loc_FFF4081D:
  ; XREF IN: 0xFFF40813(Code_Near_Jump), 0xFFF40816(Code_Near_Jump)
  FFF4081D  FB2236370000      mov.l   #byte_3736, r2  ; XREF OUT: 0x00003736:byte_3736
  FFF40823  C72731            mov.b   r7, 31h[r2]
  FFF40826  962F              mov.w   r7, 32h[r2]
  FFF40828  EF25              mov.l   r2, r5
  FFF4082A  6674              mov.l   #7, r4
loc_FFF4082C:
  ; XREF IN: 0xFFF40831(Code_Near_Jump)
  FFF4082C  FD2157            mov.w   r7, [r5+]
  FFF4082F  6014              sub     #1, r4
  FFF40831  21FB              bne.b   loc_FFF4082C  ; XREF OUT: 0xFFF4082C:loc_FFF4082C
  FFF40833  66C4              mov.l   #0Ch, r4
  FFF40835  712522            add     #22h, r2, r5 ; '"'
loc_FFF40838:
  ; XREF IN: 0xFFF4083D(Code_Near_Jump)
  FFF40838  FD2057            mov.b   r7, [r5+]
  FFF4083B  6014              sub     #1, r4
  FFF4083D  21FB              bne.b   loc_FFF40838  ; XREF OUT: 0xFFF40838:loc_FFF40838
  FFF4083F  6603              mov.l   #0, r3
  FFF40841  71240E            add     #0Eh, r2, r4
  FFF40844  712F2E            add     #2Eh, r2, r15 ; '.'
  FFF40847  71211E            add     #1Eh, r2, r1
loc_FFF4084A:
  ; XREF IN: 0xFFF40860(Code_Near_Jump)
  FFF4084A  EF35              mov.l   r3, r5
  FFF4084C  6415              and     #1, r5
  FFF4084E  6602              mov.l   #0, r2
  FFF40850  6213              add     #1, r3
  FFF40852  3D4400            mov.w   #0, 8[r4]
  FFF40855  FE1512            mov.w   r2, [r5, r1]
  FFF40858  FE05F2            mov.b   r2, [r5, r15]
  FFF4085B  FD2147            mov.w   r7, [r4+]
  FFF4085E  6143              cmp     #4, r3
  FFF40860  29EA              blt.b   loc_FFF4084A  ; XREF OUT: 0xFFF4084A:loc_FFF4084A
  FFF40862  F9662100          mov.l   #0, 84h[r6]
  FFF40866  754410            mov.l   #10h, r4
  FFF40869  716562            add     #62h, r6, r5 ; 'b'
loc_FFF4086C:
  ; XREF IN: 0xFFF40871(Code_Near_Jump)
  FFF4086C  FD2157            mov.w   r7, [r5+]
  FFF4086F  6014              sub     #1, r4
  FFF40871  21FB              bne.b   loc_FFF4086C  ; XREF OUT: 0xFFF4086C:loc_FFF4086C
  FFF40873  F9623100001701    mov.l   #1170000h, 0C4h[r6]
  FFF4087A  C767C3            mov.b   r7, 0C3h[r6]
  FFF4087D  E7672E            mov.l   r7, 0B8h[r6]
  FFF40880  C7675F            mov.b   r7, 5Fh[r6]
  FFF40883  C76760            mov.b   r7, 60h[r6]
  FFF40886  3F6702            rtsd    #8, r6-r7
loc_FFF40889:
  ; XREF IN: 0xFFF40819(Code_Near_Jump)
  FFF40889  FB5236370000      mov.l   #byte_3736, r5  ; XREF OUT: 0x00003736:byte_3736
  FFF4088F  F85400            mov.b   #0, [r5]
  FFF40892  3F6702            rtsd    #8, r6-r7
loc_FFF40895:
  ; XREF IN: 0xFFF4081B(Code_Near_Jump)
  FFF40895  3F6702            rtsd    #8, r6-r7
