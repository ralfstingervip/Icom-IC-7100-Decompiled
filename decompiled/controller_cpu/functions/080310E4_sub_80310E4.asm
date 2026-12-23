; ============================================================================
; Function: sub_80310E4
; Address:  0x080310E4 - 0x08031146 (size=98 bytes, chunks=1)
; Callers (14):
;   <- 0x0802FD64 (sub_802FD28) [Code_Near_Call]
;   <- 0x08030566 (sub_8030528) [Code_Near_Call]
;   <- 0x080305D2 (sub_8030588) [Code_Near_Call]
;   <- 0x08030E36 (sub_8030E08) [Code_Near_Call]
;   <- 0x080374DA (sub_8036142) [Code_Near_Call]
;   <- 0x080374EA (sub_8036142) [Code_Near_Call]
;   <- 0x080375E0 (sub_8036142) [Code_Near_Call]
;   <- 0x080375EC (sub_8036142) [Code_Near_Call]
;   <- 0x08038BEA (sub_8036142) [Code_Near_Call]
;   <- 0x08038C76 (sub_8036142) [Code_Near_Call]
;   <- 0x08064E0A (sub_8064DA4) [Code_Near_Call]
;   <- 0x0806506E (sub_8064F6A) [Code_Near_Call]
;   <- 0x08065134 (sub_8064F6A) [Code_Near_Call]
;   <- 0x080651FE (sub_8064F6A) [Code_Near_Call]
; ============================================================================

sub_80310E4:
  ; XREF IN: 0x0802FD64(Code_Near_Call), 0x08030566(Code_Near_Call), 0x080305D2(Code_Near_Call), 0x08030E36(Code_Near_Call), 0x080374DA(Code_Near_Call), 0x080374EA(Code_Near_Call), 0x080375E0(Code_Near_Call), 0x080375EC(Code_Near_Call), ... (+6)
  080310E4  0300              MOVS    R3, R0
  080310E6  0020              MOVS    R0, #0
loc_80310E8:
  ; XREF IN: 0x080310FE(Code_Near_Jump)
  080310E8  13F0030F          TST.W   R3, #3
  080310EC  09D0              BEQ     loc_8031102  ; XREF OUT: 0x08031102:loc_8031102
  080310EE  521E              SUBS    R2, R2, #1
  080310F0  22BF              ITTT CS
  080310F2  13F8010B          LDRBCS.W R0, [R3],#1
  080310F6  11F801CB          LDRBCS.W R12, [R1],#1
  080310FA  B0EB0C00          SUBSCS.W R0, R0, R12
  080310FE  F3D0              BEQ     loc_80310E8  ; XREF OUT: 0x080310E8:loc_80310E8
  08031100  7047              BX      LR
loc_8031102:
  ; XREF IN: 0x080310EC(Code_Near_Jump), 0x08031110(Code_Near_Jump)
  08031102  121F              SUBS    R2, R2, #4
  08031104  22BF              ITTT CS
  08031106  53F8040B          LDRCS.W R0, [R3],#4
  0803110A  51F804CB          LDRCS.W R12, [R1],#4
  0803110E  6045              CMPCS   R0, R12
  08031110  F7D0              BEQ     loc_8031102  ; XREF OUT: 0x08031102:loc_8031102
  08031112  121D              ADDS    R2, R2, #4
  08031114  0AD2              BCS     loc_803112C  ; XREF OUT: 0x0803112C:loc_803112C
  08031116  00BA              REV     R0, R0
  08031118  9CFA8CFC          REV.W   R12, R12
  0803111C  B0EB0C00          SUBS.W  R0, R0, R12
  08031120  38BF              IT CC
  08031122  6FF00000          MOVCC   R0, #0xFFFFFFFF
  08031126  88BF              IT HI
  08031128  0120              MOVHI   R0, #1
  0803112A  7047              BX      LR
loc_803112C:
  ; XREF IN: 0x08031114(Code_Near_Jump), 0x0803113C(Code_Near_Jump)
  0803112C  521E              SUBS    R2, R2, #1
  0803112E  22BF              ITTT CS
  08031130  13F8010B          LDRBCS.W R0, [R3],#1
  08031134  11F801CB          LDRBCS.W R12, [R1],#1
  08031138  B0EB0C00          SUBSCS.W R0, R0, R12
  0803113C  F6D0              BEQ     loc_803112C  ; XREF OUT: 0x0803112C:loc_803112C
  0803113E  521C              ADDS    R2, R2, #1
  08031140  08BF              IT EQ
  08031142  1046              MOVEQ   R0, R2
  08031144  7047              BX      LR
