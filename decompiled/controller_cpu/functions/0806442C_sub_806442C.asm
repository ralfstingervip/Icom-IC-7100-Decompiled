; ============================================================================
; Function: sub_806442C
; Address:  0x0806442C - 0x08064790 (size=868 bytes, chunks=1)
; Callers (1):
;   <- 0x08064416 (sub_80643B8) [Code_Near_Call]
; ============================================================================

sub_806442C:
  ; XREF IN: 0x08064416(Code_Near_Call)
  0806442C  83B0              SUB     SP, SP, #0xC
  0806442E  0020              MOVS    R0, #0
  08064430  DFF8D813          LDR.W   R1, =byte_20001E24  ; XREF OUT: 0x0806480C:off_806480C, 0x20001E24:byte_20001E24
  08064434  8A7B              LDRB    R2, [R1,#(byte_20001E32 - 0x20001E24)]  ; XREF OUT: 0x20001E32:byte_20001E32
  08064436  8DF80820          STRB.W  R2, [SP,#0xC+var_4]
  0806443A  CA7B              LDRB    R2, [R1,#(byte_20001E33 - 0x20001E24)]  ; XREF OUT: 0x20001E33:byte_20001E33
  0806443C  8DF80020          STRB.W  R2, [SP,#0xC+var_C]
  08064440  0A7C              LDRB    R2, [R1,#(byte_20001E34 - 0x20001E24)]  ; XREF OUT: 0x20001E34:byte_20001E34
  08064442  8DF80420          STRB.W  R2, [SP,#0xC+var_8]
  08064446  9DF80820          LDRB.W  R2, [SP,#0xC+var_4]
  0806444A  1206              LSLS    R2, R2, #0x18
  0806444C  42D4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  0806444E  9DF80820          LDRB.W  R2, [SP,#0xC+var_4]
  08064452  5206              LSLS    R2, R2, #0x19
  08064454  3ED4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  08064456  9DF80820          LDRB.W  R2, [SP,#0xC+var_4]
  0806445A  9206              LSLS    R2, R2, #0x1A
  0806445C  3AD4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  0806445E  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064462  1206              LSLS    R2, R2, #0x18
  08064464  36D5              BPL     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  08064466  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  0806446A  5206              LSLS    R2, R2, #0x19
  0806446C  32D4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  0806446E  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064472  9206              LSLS    R2, R2, #0x1A
  08064474  2ED4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  08064476  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  0806447A  D206              LSLS    R2, R2, #0x1B
  0806447C  2AD4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  0806447E  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064482  1207              LSLS    R2, R2, #0x1C
  08064484  26D4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  08064486  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  0806448A  5207              LSLS    R2, R2, #0x1D
  0806448C  22D4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  0806448E  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064492  9207              LSLS    R2, R2, #0x1E
  08064494  1ED4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  08064496  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  0806449A  D207              LSLS    R2, R2, #0x1F
  0806449C  1AD4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  0806449E  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  080644A2  1206              LSLS    R2, R2, #0x18
  080644A4  16D4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  080644A6  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  080644AA  5206              LSLS    R2, R2, #0x19
  080644AC  12D5              BPL     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  080644AE  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  080644B2  9206              LSLS    R2, R2, #0x1A
  080644B4  0ED4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  080644B6  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  080644BA  1207              LSLS    R2, R2, #0x1C
  080644BC  0AD4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  080644BE  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  080644C2  5207              LSLS    R2, R2, #0x1D
  080644C4  06D4              BMI     loc_80644D4  ; XREF OUT: 0x080644D4:loc_80644D4
  080644C6  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  080644CA  9207              LSLS    R2, R2, #0x1E
  080644CC  58BF              IT PL
  080644CE  0520              MOVPL   R0, #5
  080644D0  40F15C81          BPL.W   loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
loc_80644D4:
  ; XREF IN: 0x0806444C(Code_Near_Jump), 0x08064454(Code_Near_Jump), 0x0806445C(Code_Near_Jump), 0x08064464(Code_Near_Jump), 0x0806446C(Code_Near_Jump), 0x08064474(Code_Near_Jump), 0x0806447C(Code_Near_Jump), 0x08064484(Code_Near_Jump), ... (+8)
  080644D4  9DF80820          LDRB.W  R2, [SP,#0xC+var_4]
  080644D8  1206              LSLS    R2, R2, #0x18
  080644DA  42D4              BMI     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  080644DC  9DF80820          LDRB.W  R2, [SP,#0xC+var_4]
  080644E0  5206              LSLS    R2, R2, #0x19
  080644E2  3ED4              BMI     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  080644E4  9DF80820          LDRB.W  R2, [SP,#0xC+var_4]
  080644E8  9206              LSLS    R2, R2, #0x1A
  080644EA  3AD4              BMI     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  080644EC  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  080644F0  1206              LSLS    R2, R2, #0x18
  080644F2  36D5              BPL     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  080644F4  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  080644F8  5206              LSLS    R2, R2, #0x19
  080644FA  32D4              BMI     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  080644FC  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064500  9206              LSLS    R2, R2, #0x1A
  08064502  2ED4              BMI     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  08064504  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064508  D206              LSLS    R2, R2, #0x1B
  0806450A  2AD4              BMI     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  0806450C  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064510  1207              LSLS    R2, R2, #0x1C
  08064512  26D4              BMI     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  08064514  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064518  5207              LSLS    R2, R2, #0x1D
  0806451A  22D5              BPL     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  0806451C  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064520  9207              LSLS    R2, R2, #0x1E
  08064522  1ED4              BMI     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  08064524  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064528  D207              LSLS    R2, R2, #0x1F
  0806452A  1AD4              BMI     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  0806452C  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  08064530  1206              LSLS    R2, R2, #0x18
  08064532  16D4              BMI     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  08064534  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  08064538  5206              LSLS    R2, R2, #0x19
  0806453A  12D5              BPL     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  0806453C  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  08064540  9206              LSLS    R2, R2, #0x1A
  08064542  0ED4              BMI     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  08064544  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  08064548  1207              LSLS    R2, R2, #0x1C
  0806454A  0AD4              BMI     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  0806454C  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  08064550  5207              LSLS    R2, R2, #0x1D
  08064552  06D4              BMI     loc_8064562  ; XREF OUT: 0x08064562:loc_8064562
  08064554  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  08064558  9207              LSLS    R2, R2, #0x1E
  0806455A  58BF              IT PL
  0806455C  0620              MOVPL   R0, #6
  0806455E  40F11581          BPL.W   loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
loc_8064562:
  ; XREF IN: 0x080644DA(Code_Near_Jump), 0x080644E2(Code_Near_Jump), 0x080644EA(Code_Near_Jump), 0x080644F2(Code_Near_Jump), 0x080644FA(Code_Near_Jump), 0x08064502(Code_Near_Jump), 0x0806450A(Code_Near_Jump), 0x08064512(Code_Near_Jump), ... (+8)
  08064562  9DF80820          LDRB.W  R2, [SP,#0xC+var_4]
  08064566  1206              LSLS    R2, R2, #0x18
  08064568  42D4              BMI     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  0806456A  9DF80820          LDRB.W  R2, [SP,#0xC+var_4]
  0806456E  5206              LSLS    R2, R2, #0x19
  08064570  3ED4              BMI     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  08064572  9DF80820          LDRB.W  R2, [SP,#0xC+var_4]
  08064576  9206              LSLS    R2, R2, #0x1A
  08064578  3AD4              BMI     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  0806457A  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  0806457E  1206              LSLS    R2, R2, #0x18
  08064580  36D5              BPL     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  08064582  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064586  5206              LSLS    R2, R2, #0x19
  08064588  32D4              BMI     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  0806458A  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  0806458E  9206              LSLS    R2, R2, #0x1A
  08064590  2ED4              BMI     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  08064592  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064596  D206              LSLS    R2, R2, #0x1B
  08064598  2AD4              BMI     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  0806459A  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  0806459E  1207              LSLS    R2, R2, #0x1C
  080645A0  26D4              BMI     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  080645A2  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  080645A6  5207              LSLS    R2, R2, #0x1D
  080645A8  22D4              BMI     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  080645AA  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  080645AE  9207              LSLS    R2, R2, #0x1E
  080645B0  1ED4              BMI     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  080645B2  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  080645B6  D207              LSLS    R2, R2, #0x1F
  080645B8  1AD5              BPL     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  080645BA  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  080645BE  1206              LSLS    R2, R2, #0x18
  080645C0  16D4              BMI     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  080645C2  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  080645C6  5206              LSLS    R2, R2, #0x19
  080645C8  12D5              BPL     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  080645CA  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  080645CE  9206              LSLS    R2, R2, #0x1A
  080645D0  0ED4              BMI     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  080645D2  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  080645D6  1207              LSLS    R2, R2, #0x1C
  080645D8  0AD4              BMI     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  080645DA  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  080645DE  5207              LSLS    R2, R2, #0x1D
  080645E0  06D4              BMI     loc_80645F0  ; XREF OUT: 0x080645F0:loc_80645F0
  080645E2  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  080645E6  9207              LSLS    R2, R2, #0x1E
  080645E8  58BF              IT PL
  080645EA  0720              MOVPL   R0, #7
  080645EC  40F1CE80          BPL.W   loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
loc_80645F0:
  ; XREF IN: 0x08064568(Code_Near_Jump), 0x08064570(Code_Near_Jump), 0x08064578(Code_Near_Jump), 0x08064580(Code_Near_Jump), 0x08064588(Code_Near_Jump), 0x08064590(Code_Near_Jump), 0x08064598(Code_Near_Jump), 0x080645A0(Code_Near_Jump), ... (+8)
  080645F0  9DF80820          LDRB.W  R2, [SP,#0xC+var_4]
  080645F4  1206              LSLS    R2, R2, #0x18
  080645F6  42D4              BMI     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  080645F8  9DF80820          LDRB.W  R2, [SP,#0xC+var_4]
  080645FC  5206              LSLS    R2, R2, #0x19
  080645FE  3ED4              BMI     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064600  9DF80820          LDRB.W  R2, [SP,#0xC+var_4]
  08064604  9206              LSLS    R2, R2, #0x1A
  08064606  3AD4              BMI     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064608  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  0806460C  1206              LSLS    R2, R2, #0x18
  0806460E  36D5              BPL     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064610  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064614  5206              LSLS    R2, R2, #0x19
  08064616  32D4              BMI     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064618  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  0806461C  9206              LSLS    R2, R2, #0x1A
  0806461E  2ED4              BMI     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064620  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064624  D206              LSLS    R2, R2, #0x1B
  08064626  2AD4              BMI     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064628  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  0806462C  1207              LSLS    R2, R2, #0x1C
  0806462E  26D5              BPL     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064630  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064634  5207              LSLS    R2, R2, #0x1D
  08064636  22D4              BMI     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064638  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  0806463C  9207              LSLS    R2, R2, #0x1E
  0806463E  1ED4              BMI     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064640  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064644  D207              LSLS    R2, R2, #0x1F
  08064646  1AD4              BMI     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064648  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  0806464C  1206              LSLS    R2, R2, #0x18
  0806464E  16D4              BMI     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064650  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  08064654  5206              LSLS    R2, R2, #0x19
  08064656  12D5              BPL     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064658  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  0806465C  9206              LSLS    R2, R2, #0x1A
  0806465E  0ED4              BMI     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064660  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  08064664  1207              LSLS    R2, R2, #0x1C
  08064666  0AD4              BMI     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064668  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  0806466C  5207              LSLS    R2, R2, #0x1D
  0806466E  06D4              BMI     loc_806467E  ; XREF OUT: 0x0806467E:loc_806467E
  08064670  9DF80420          LDRB.W  R2, [SP,#0xC+var_8]
  08064674  9207              LSLS    R2, R2, #0x1E
  08064676  58BF              IT PL
  08064678  0820              MOVPL   R0, #8
  0806467A  40F18780          BPL.W   loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
loc_806467E:
  ; XREF IN: 0x080645F6(Code_Near_Jump), 0x080645FE(Code_Near_Jump), 0x08064606(Code_Near_Jump), 0x0806460E(Code_Near_Jump), 0x08064616(Code_Near_Jump), 0x0806461E(Code_Near_Jump), 0x08064626(Code_Near_Jump), 0x0806462E(Code_Near_Jump), ... (+8)
  0806467E  0A7F              LDRB    R2, [R1,#(byte_20001E40 - 0x20001E24)]  ; XREF OUT: 0x20001E40:byte_20001E40
  08064680  203A              SUBS    R2, #0x20 ; ' '
  08064682  212A              CMP     R2, #0x21 ; '!'
  08064684  3FBF              ITTTT CC
  08064686  497F              LDRBCC  R1, [R1,#(byte_20001E41 - 0x20001E24)]  ; XREF OUT: 0x20001E41:byte_20001E41
  08064688  4031              ADDCC   R1, #0x40 ; '@'
  0806468A  C9B2              UXTBCC  R1, R1
  0806468C  2129              CMPCC   R1, #0x21 ; '!'
  0806468E  45D2              BCS     loc_806471C  ; XREF OUT: 0x0806471C:loc_806471C
  08064690  9DF80810          LDRB.W  R1, [SP,#0xC+var_4]
  08064694  0906              LSLS    R1, R1, #0x18
  08064696  79D5              BPL     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  08064698  9DF80810          LDRB.W  R1, [SP,#0xC+var_4]
  0806469C  4906              LSLS    R1, R1, #0x19
  0806469E  75D5              BPL     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  080646A0  9DF80810          LDRB.W  R1, [SP,#0xC+var_4]
  080646A4  8906              LSLS    R1, R1, #0x1A
  080646A6  71D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  080646A8  9DF80010          LDRB.W  R1, [SP,#0xC+var_C]
  080646AC  0906              LSLS    R1, R1, #0x18
  080646AE  6DD4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  080646B0  9DF80010          LDRB.W  R1, [SP,#0xC+var_C]
  080646B4  4906              LSLS    R1, R1, #0x19
  080646B6  69D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  080646B8  9DF80010          LDRB.W  R1, [SP,#0xC+var_C]
  080646BC  8906              LSLS    R1, R1, #0x1A
  080646BE  65D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  080646C0  9DF80010          LDRB.W  R1, [SP,#0xC+var_C]
  080646C4  C906              LSLS    R1, R1, #0x1B
  080646C6  61D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  080646C8  9DF80010          LDRB.W  R1, [SP,#0xC+var_C]
  080646CC  0907              LSLS    R1, R1, #0x1C
  080646CE  5DD4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  080646D0  9DF80010          LDRB.W  R1, [SP,#0xC+var_C]
  080646D4  4907              LSLS    R1, R1, #0x1D
  080646D6  59D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  080646D8  9DF80010          LDRB.W  R1, [SP,#0xC+var_C]
  080646DC  8907              LSLS    R1, R1, #0x1E
  080646DE  55D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  080646E0  9DF80010          LDRB.W  R1, [SP,#0xC+var_C]
  080646E4  C907              LSLS    R1, R1, #0x1F
  080646E6  51D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  080646E8  9DF80410          LDRB.W  R1, [SP,#0xC+var_8]
  080646EC  0906              LSLS    R1, R1, #0x18
  080646EE  4DD4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  080646F0  9DF80410          LDRB.W  R1, [SP,#0xC+var_8]
  080646F4  4906              LSLS    R1, R1, #0x19
  080646F6  49D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  080646F8  9DF80410          LDRB.W  R1, [SP,#0xC+var_8]
  080646FC  8906              LSLS    R1, R1, #0x1A
  080646FE  45D5              BPL     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  08064700  9DF80410          LDRB.W  R1, [SP,#0xC+var_8]
  08064704  0907              LSLS    R1, R1, #0x1C
  08064706  41D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  08064708  9DF80410          LDRB.W  R1, [SP,#0xC+var_8]
  0806470C  4907              LSLS    R1, R1, #0x1D
  0806470E  3DD5              BPL     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  08064710  9DF80410          LDRB.W  R1, [SP,#0xC+var_8]
  08064714  8907              LSLS    R1, R1, #0x1E
  08064716  39D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  08064718  0120              MOVS    R0, #1
  0806471A  37E0              B       loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
loc_806471C:
  ; XREF IN: 0x0806468E(Code_Near_Jump)
  0806471C  9DF80810          LDRB.W  R1, [SP,#0xC+var_4]
  08064720  9DF80020          LDRB.W  R2, [SP,#0xC+var_C]
  08064724  1143              ORRS    R1, R2
  08064726  0A06              LSLS    R2, R1, #0x18
  08064728  30D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  0806472A  4A06              LSLS    R2, R1, #0x19
  0806472C  2ED4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  0806472E  8906              LSLS    R1, R1, #0x1A
  08064730  2CD4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  08064732  9DF80010          LDRB.W  R1, [SP,#0xC+var_C]
  08064736  C906              LSLS    R1, R1, #0x1B
  08064738  28D5              BPL     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  0806473A  9DF80010          LDRB.W  R1, [SP,#0xC+var_C]
  0806473E  0907              LSLS    R1, R1, #0x1C
  08064740  24D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  08064742  9DF80010          LDRB.W  R1, [SP,#0xC+var_C]
  08064746  4907              LSLS    R1, R1, #0x1D
  08064748  20D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  0806474A  9DF80010          LDRB.W  R1, [SP,#0xC+var_C]
  0806474E  8907              LSLS    R1, R1, #0x1E
  08064750  1CD4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  08064752  9DF80010          LDRB.W  R1, [SP,#0xC+var_C]
  08064756  C907              LSLS    R1, R1, #0x1F
  08064758  18D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  0806475A  9DF80410          LDRB.W  R1, [SP,#0xC+var_8]
  0806475E  0906              LSLS    R1, R1, #0x18
  08064760  14D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  08064762  9DF80410          LDRB.W  R1, [SP,#0xC+var_8]
  08064766  4906              LSLS    R1, R1, #0x19
  08064768  10D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  0806476A  9DF80410          LDRB.W  R1, [SP,#0xC+var_8]
  0806476E  8906              LSLS    R1, R1, #0x1A
  08064770  0CD4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  08064772  9DF80410          LDRB.W  R1, [SP,#0xC+var_8]
  08064776  0907              LSLS    R1, R1, #0x1C
  08064778  08D4              BMI     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  0806477A  9DF80410          LDRB.W  R1, [SP,#0xC+var_8]
  0806477E  4907              LSLS    R1, R1, #0x1D
  08064780  04D5              BPL     loc_806478C  ; XREF OUT: 0x0806478C:loc_806478C
  08064782  9DF80410          LDRB.W  R1, [SP,#0xC+var_8]
  08064786  8907              LSLS    R1, R1, #0x1E
  08064788  58BF              IT PL
  0806478A  0420              MOVPL   R0, #4
loc_806478C:
  ; XREF IN: 0x080644D0(Code_Near_Jump), 0x0806455E(Code_Near_Jump), 0x080645EC(Code_Near_Jump), 0x0806467A(Code_Near_Jump), 0x08064696(Code_Near_Jump), 0x0806469E(Code_Near_Jump), 0x080646A6(Code_Near_Jump), 0x080646AE(Code_Near_Jump), ... (+27)
  0806478C  03B0              ADD     SP, SP, #0xC
  0806478E  7047              BX      LR
