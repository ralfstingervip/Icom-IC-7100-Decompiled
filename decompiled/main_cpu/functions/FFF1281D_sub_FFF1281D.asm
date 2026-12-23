; ============================================================================
; Function: sub_FFF1281D
; Address:  0xFFF1281D - 0xFFF128B2 (size=149 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF12D8D (sub_FFF1268F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF214F3 (sub_FFF214F3) [Code_Near_Call]
; ============================================================================

sub_FFF1281D:
  ; XREF IN: 0xFFF12D8D(Code_Near_Call)
  FFF1281D  6E69              pushm   r6-r9
  FFF1281F  6040              sub     #4, sp
  FFF12821  5B19              movu.b  r1, r9
  FFF12823  6647              mov.l   #4, r7
  FFF12825  5B28              movu.b  r2, r8
  FFF12827  F80600            mov.l   #0, 4+var_4[sp]
  FFF1282A  EF76              mov.l   r7, r6
  FFF1282C  6109              cmp     #0, r9
  FFF1282E  2010              beq.b   loc_FFF1283E  ; XREF OUT: 0xFFF1283E:loc_FFF1283E
  FFF12830  6129              cmp     #2, r9
  FFF12832  200C              beq.b   loc_FFF1283E  ; XREF OUT: 0xFFF1283E:loc_FFF1283E
  FFF12834  6119              cmp     #1, r9
  FFF12836  200E              beq.b   loc_FFF12844  ; XREF OUT: 0xFFF12844:loc_FFF12844
  FFF12838  6139              cmp     #3, r9
  FFF1283A  2019              beq.b   loc_FFF12853  ; XREF OUT: 0xFFF12853:loc_FFF12853
  FFF1283C  2E19              bra.b   loc_FFF12855  ; XREF OUT: 0xFFF12855:loc_FFF12855
loc_FFF1283E:
  ; XREF IN: 0xFFF1282E(Code_Near_Jump), 0xFFF12832(Code_Near_Jump)
  FFF1283E  FB7A2C01          mov.l   #12Ch, r7
  FFF12842  2E0E              bra.b   loc_FFF12850  ; XREF OUT: 0xFFF12850:loc_FFF12850
loc_FFF12844:
  ; XREF IN: 0xFFF12836(Code_Near_Jump)
  FFF12844  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1284A  B8C7              movu.w  4[r4], r7
  FFF1284C  FD748705          div     #5, r7
loc_FFF12850:
  ; XREF IN: 0xFFF12842(Code_Near_Jump)
  FFF12850  6646              mov.l   #4, r6
  FFF12852  0B                bra.s   loc_FFF12855  ; XREF OUT: 0xFFF12855:loc_FFF12855
loc_FFF12853:
  ; XREF IN: 0xFFF1283A(Code_Near_Jump)
  FFF12853  6686              mov.l   #8, r6
loc_FFF12855:
  ; XREF IN: 0xFFF1283C(Code_Near_Jump), 0xFFF12852(Code_Near_Jump)
  FFF12855  6108              cmp     #0, r8
  FFF12857  13                beq.s   loc_FFF1285A  ; XREF OUT: 0xFFF1285A:loc_FFF1285A
  FFF12858  7E16              neg     r6
loc_FFF1285A:
  ; XREF IN: 0xFFF12857(Code_Near_Jump)
  FFF1285A  6611              mov.l   #1, r1
  FFF1285C  0597EC00          bsr.a   sub_FFF214F3  ; XREF OUT: 0xFFF214F3:sub_FFF214F3
  FFF12860  711580            add     #-80h, r1, r5
  FFF12863  CF66              mov.b   r6, r6
  FFF12865  CF55              mov.b   r5, r5
  FFF12867  FF3465            mul     r6, r5, r4
  FFF1286A  5F73              movu.w  r7, r3
  FFF1286C  4B43              add     r4, r3
  FFF1286E  6604              mov.l   #0, r4
  FFF12870  6103              cmp     #0, r3
  FFF12872  2806              bge.b   loc_FFF12878  ; XREF OUT: 0xFFF12878:loc_FFF12878
  FFF12874  6614              mov.l   #1, r4
  FFF12876  7E13              neg     r3
loc_FFF12878:
  ; XREF IN: 0xFFF12872(Code_Near_Jump)
  FFF12878  6108              cmp     #0, r8
  FFF1287A  15                beq.s   loc_FFF1287F  ; XREF OUT: 0xFFF1287F:loc_FFF1287F
  FFF1287B  FD74D401          xor     #1, r4
loc_FFF1287F:
  ; XREF IN: 0xFFF1287A(Code_Near_Jump)
  FFF1287F  7C04              btst    #0, r4
  FFF12881  FCFD0201          bmgeu   #7, 4+var_3[sp].b
  FFF12885  FB429AC10000      mov.l   #byte_C19A, r4  ; XREF OUT: 0x0000C19A:byte_C19A
  FFF1288B  FEC945            movu.b  [r9, r4], r5
  FFF1288E  6624              mov.l   #2, r4
  FFF12890  4354              sub     r5, r4
  FFF12892  B00D              movu.b  4+var_3[sp], r5
  FFF12894  6434              and     #3, r4
  FFF12896  7625FC00          and     #0FCh, r5
  FFF1289A  5745              or      r4, r5
  FFF1289C  800D              mov.b   r5, 4+var_3[sp]
  FFF1289E  B80D              movu.w  4+var_2[sp], r5
  FFF128A0  7623FF03          and     #3FFh, r3
  FFF128A4  772500FC00        and     #0FC00h, r5
  FFF128A9  5735              or      r3, r5
  FFF128AB  900D              mov.w   r5, 4+var_2[sp]
  FFF128AD  EC01              mov.l   4+var_4[sp], r1
  FFF128AF  3F6905            rtsd    #14h, r6-r9
